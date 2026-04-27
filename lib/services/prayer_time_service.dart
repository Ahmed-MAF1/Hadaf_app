import 'package:adhan/adhan.dart';
import 'package:geolocator/geolocator.dart';
import 'notification_service.dart';
import 'storage_service.dart';

class PrayerTimeService {
  static final PrayerTimeService _instance = PrayerTimeService._internal();
  factory PrayerTimeService() => _instance;
  PrayerTimeService._internal();

  Future<void> schedulePrayerNotifications({int? preNoticeMinutes}) async {
    final storage = StorageService.instance;
    if (!storage.getNotificationsEnabled()) return;
    
    bool isArabic = storage.getLanguage() == 'ar';
    int mins = preNoticeMinutes ?? storage.getPreNotificationMinutes();

    try {
      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.low);
      
      final coordinates = Coordinates(position.latitude, position.longitude);
      
      final params = CalculationMethod.egyptian.getParameters();
      params.madhab = Madhab.shafi;

      final prayerTimes = PrayerTimes.today(coordinates, params);

      final Map<String, DateTime> prayersMap = {
        isArabic ? 'الفجر' : 'Fajr': prayerTimes.fajr,
        isArabic ? 'الظهر' : 'Dhuhr': prayerTimes.dhuhr,
        isArabic ? 'العصر' : 'Asr': prayerTimes.asr,
        isArabic ? 'المغرب' : 'Maghrib': prayerTimes.maghrib,
        isArabic ? 'العشاء' : 'Isha': prayerTimes.isha,
      };

      await NotificationService().scheduleAllPrayers(
        prayerTimes: prayersMap,
        preNoticeMinutes: mins,
        isArabic: isArabic,
      );

      print("تمت جدولة كافة الصلوات بنجاح لـ ${position.latitude}");
      
    } catch (e) {
      print("خطأ في جلب الموقع أو الجدولة: $e");
    }
  }

  Future<void> showActivationNotification(bool isArabic) async {
    int mins = StorageService.instance.getPreNotificationMinutes();
    await NotificationService().showInstantNotification(
      isArabic ? 'تم تفعيل تنبيهات الأذان 🕌' : 'Prayer Alerts Activated',
      isArabic
          ? 'ستصلك تنبيهات الصلاة مع تذكير مسبق قبلها بـ $mins دقيقة'
          : 'You will receive prayer alerts with a $mins-minute pre-reminder',
    );
  }
}