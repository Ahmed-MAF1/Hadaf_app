import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz;

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  Future<void> init() async {
    tz.initializeTimeZones();
    tz.setLocalLocation(tz.getLocation('Africa/Cairo'));

    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const InitializationSettings settings = InitializationSettings(
      android: androidSettings,
      iOS: DarwinInitializationSettings(),
    );

    await _notificationsPlugin.initialize(settings);

    _createNotificationChannels();
  }

  Future<void> _createNotificationChannels() async {
    const AndroidNotificationChannel prayerChannel = AndroidNotificationChannel(
      'prayer_alerts_channel',
      'تنبيهات الأذان',
      description: 'هذه القناة مخصصة لصوت الأذان الفعلي',
      importance: Importance.max,
      playSound: true,
      sound: RawResourceAndroidNotificationSound('azan'),
    );

    const AndroidNotificationChannel prePrayerChannel =
        AndroidNotificationChannel(
          'pre_prayer_channel',
          'تنبيهات ما قبل الصلاة',
          description: 'هذه القناة مخصصة للتنبيهات قبل موعد الأذان',
          importance: Importance.high,
          playSound: true,
        );

    final androidPlugin = _notificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();

    await androidPlugin?.createNotificationChannel(prayerChannel);
    await androidPlugin?.createNotificationChannel(prePrayerChannel);
  }

  Future<void> showInstantNotification(String title, String body) async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
          'instant_channel',
          'إشعارات فورية',
          importance: Importance.max,
          priority: Priority.high,
        );

    await _notificationsPlugin.show(
      0,
      title,
      body,
      const NotificationDetails(android: androidDetails),
    );
  }

  Future<void> schedulePrayerNotification({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledTime,
  }) async {
    await _notificationsPlugin.zonedSchedule(
      id,
      title,
      body,
      tz.TZDateTime.from(scheduledTime, tz.local),
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'prayer_alerts_channel',
          'تنبيهات الأذان',
          importance: Importance.max,
          priority: Priority.high,
          sound: RawResourceAndroidNotificationSound('azan'),
          autoCancel: false,
          ongoing: false,
        ),
      ),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
    );
  }

  Future<void> scheduleAllPrayers({
    required Map<String, DateTime> prayerTimes,
    required int preNoticeMinutes,
    required bool isArabic,
  }) async {
    await _notificationsPlugin.cancelAll();

    await scheduleDailySadaqah();

    int idCounter = 1;

    for (var entry in prayerTimes.entries) {
      final name = entry.key;
      final time = entry.value;

      if (time.isAfter(DateTime.now())) {
        await schedulePrayerNotification(
          id: idCounter++,
          title: isArabic ? 'حان الآن موعد صلاة $name' : 'It is time for $name',
          body: isArabic ? 'الله أكبر، الله أكبر..' : 'Allahu Akbar..',
          scheduledTime: time,
        );
      }

      final preTime = time.subtract(Duration(minutes: preNoticeMinutes));
      if (preTime.isAfter(DateTime.now())) {
        await _notificationsPlugin.zonedSchedule(
          idCounter++,
          isArabic ? 'تذكير باقتراب الصلاة' : 'Prayer Reminder',
          isArabic
              ? 'باقي $preNoticeMinutes دقائق على صلاة $name'
              : '$preNoticeMinutes min left for $name',
          tz.TZDateTime.from(preTime, tz.local),
          const NotificationDetails(
            android: AndroidNotificationDetails(
              'pre_prayer_channel',
              'تنبيهات ما قبل الصلاة',
              importance: Importance.high,
              priority: Priority.high,
            ),
          ),
          androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
          uiLocalNotificationDateInterpretation:
              UILocalNotificationDateInterpretation.absoluteTime,
        );
      }
    }
  }

  Future<void> cancelAll() async => await _notificationsPlugin.cancelAll();

  Future<void> scheduleDailySadaqah() async {
    await _notificationsPlugin.zonedSchedule(
      100,
      'تذكير بالصدقة',
      'ما نقص مال من صدقة.. لا تنسَ صدقة اليوم ✨',
      _nextInstanceOfTenAM(),
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'sadaqah_channel',
          'إشعارات الصدقة',
          importance: Importance.max,
          priority: Priority.high,
        ),
      ),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      matchDateTimeComponents: DateTimeComponents.time,
    );
  }

  tz.TZDateTime _nextInstanceOfTenAM() {
    final tz.TZDateTime now = tz.TZDateTime.now(tz.local);
    tz.TZDateTime scheduledDate = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      10,
      0,
    );
    if (scheduledDate.isBefore(now))
      scheduledDate = scheduledDate.add(const Duration(days: 1));
    return scheduledDate;
  }
}
