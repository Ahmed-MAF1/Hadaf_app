import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import '../providers/locale_provider.dart';
import '../providers/theme_provider.dart'; 
import '../services/storage_service.dart';
import '../services/notification_service.dart';
import '../l10n/app_localizations.dart';
import 'package:permission_handler/permission_handler.dart';
import '../services/prayer_time_service.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _sadaqahReminder = true;
  int _preMinutes = 10;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final storage = StorageService.instance;
    setState(() {
      _notificationsEnabled = storage.getNotificationsEnabled();
      _sadaqahReminder = storage.getSadaqahReminder();
      _preMinutes = storage.getPreNotificationMinutes();
    });
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    final localeProvider = context.watch<LocaleProvider>();
    final themeProvider = context
        .read<ThemeProvider>(); 
    final isArabic = localeProvider.isArabic;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(localizations?.settings ?? 'Settings'),
        centerTitle: true,
      ),
      body: ListView(
        children: [
          _buildSectionHeader(context, localizations?.language ?? 'Language'),
          ListTile(
            leading: const Icon(Icons.language),
            title: Text(isArabic ? 'اختر اللغة' : 'Select Language'),
            subtitle: Text(isArabic ? 'العربية' : 'English'),
            onTap: () => _showLanguagePicker(context, localeProvider),
          ),

          const Divider(),

          _buildSectionHeader(
            context,
            localizations?.appearance ?? 'Appearance',
          ),
          SwitchListTile(
            secondary: const Icon(Icons.dark_mode),
            title: Text(isArabic ? 'الوضع الداكن' : 'Dark Mode'),
            value: themeProvider.isDarkMode,
            onChanged: (value) {
              themeProvider.toggleTheme(
                value,
              );
            },
          ),

          const Divider(),

          _buildSectionHeader(
            context,
            isArabic ? 'الإشعارات' : 'Notifications',
          ),

          SwitchListTile(
            secondary: const Icon(Icons.notifications_active),
            title: Text(isArabic ? 'إشعارات الصلاة' : 'Prayer Notifications'),
            value: _notificationsEnabled,
            onChanged: (value) async {
              if (value) {
                var status = await Permission.notification.request();
                if (status.isGranted) {
                  setState(() => _notificationsEnabled = true);
                  await StorageService.instance.setNotificationsEnabled(true);

                  await NotificationService().showInstantNotification(
                    isArabic
                        ? 'تم تفعيل تنبيهات الصلاة 🕌'
                        : 'Prayer Alerts Active',
                    isArabic
                        ? 'ستصلك التنبيهات قبل الأذان بـ $_preMinutes دقيقة'
                        : 'Reminders set for $_preMinutes mins before Adhan',
                  );

                  await PrayerTimeService().schedulePrayerNotifications(
                    preNoticeMinutes: _preMinutes,
                  );
                }
              } else {
                setState(() => _notificationsEnabled = false);
                await StorageService.instance.setNotificationsEnabled(false);
                await NotificationService().cancelAll();
              }
            },
          ),

          if (_notificationsEnabled)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isArabic
                        ? "تنبيه مسبق قبل الأذان: $_preMinutes دقيقة"
                        : "Pre-reminder: $_preMinutes min",
                    style: const TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                  Slider(
                    value: _preMinutes.toDouble(),
                    min: 10,
                    max: 30,
                    divisions: 4,
                    activeColor: const Color(0xFFD4AF37),
                    label: _preMinutes.toString(),
                    onChanged: (double value) async {
                      int newValue = value.toInt();
                      setState(() {
                        _preMinutes = newValue;
                      });
                      await StorageService.instance.setPreNotificationMinutes(
                        newValue,
                      );
                      await PrayerTimeService().schedulePrayerNotifications(
                        preNoticeMinutes: newValue,
                      );
                    },
                  ),
                ],
              ),
            ),
          SwitchListTile(
            title: Text(isArabic ? 'تذكير الصدقة اليومي' : 'Daily Sadaqah'),
            secondary: const Icon(Icons.favorite, color: Colors.redAccent),
            value: _sadaqahReminder,
            onChanged: (value) async {
              if (value) {
                var status = await Permission.notification.request();
                if (status.isDenied) {
                  return;
                }
              }

              setState(() => _sadaqahReminder = value);
              await StorageService.instance.setSadaqahReminder(value);

              if (value) {
                await NotificationService().showInstantNotification(
                  isArabic
                      ? 'تم تفعيل تذكير الصدقة ✨'
                      : 'Sadaqah Reminder Active',
                  isArabic
                      ? 'سيصلك إشعار يومي الساعة 10 صباحاً لزيادة البركة'
                      : 'You will receive a daily reminder at 10 AM',
                );

                await NotificationService().scheduleDailySadaqah();
              } else {

                await NotificationService().cancelAll();
              }
            },
          ),

          const Divider(),

          ListTile(
            leading: const Icon(Icons.share),
            title: Text(isArabic ? 'مشاركة التطبيق' : 'Share App'),
            onTap: () {
              Share.share(
                'حمل تطبيق "هدف" للإنتاجية الإسلامية وختم القرآن: [رابط التطبيق هنا]',
              );
            },
          ),

          ListTile(
            leading: const Icon(Icons.info_outline),
            title: Text(isArabic ? 'عن التطبيق' : 'About App'),
            onTap: () {
              showAboutDialog(
                context: context,
                applicationName: isArabic ? 'تطبيق هدف' : 'Hadaf App',
                applicationVersion: '1.0.0',
                applicationIcon: Icon(
                  Icons.auto_awesome,
                  color: Color(0xFFD4AF37),
                ),
                children: [
                  Text(
                    isArabic
                        ? 'تطبيق هدف هو رفيقك المسلم لزيادة الإنتاجية، يساعدك على ختم القرآن الكريم، الالتزام بالأذكار، وتنبيهك للصدقة اليومية ومواقيت الصلاة.'
                        : 'Hadaf App is your Islamic companion to increase productivity, helping you complete the Quran, stick to Azkar, and reminding you of daily charity and prayer times.',
                  ),
                  const SizedBox(height: 10),
                  Text(
                    isArabic
                        ? 'تم تطويره بكل حب لدعم المجتمع الإسلامي.'
                        : 'Developed with love to support the Islamic community.',
                  ),
                ],
              );
            },
          ),

          const Divider(),

          _buildSectionHeader(
            context,
            isArabic ? 'منطقة الخطر' : 'Danger Zone',
            color: Colors.red,
          ),
          ListTile(
            leading: const Icon(Icons.delete_forever, color: Colors.red),
            title: Text(
              isArabic ? 'مسح البيانات' : 'Reset Data',
              style: const TextStyle(color: Colors.red),
            ),
            onTap: () => _showResetConfirmation(context, isArabic),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(
    BuildContext context,
    String title, {
    Color? color,
  }) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          color: color ?? Theme.of(context).primaryColor,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  void _showLanguagePicker(BuildContext context, LocaleProvider provider) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            title: const Text('English'),
            onTap: () {
              provider.setLocale(const Locale('en'));
              Navigator.pop(context);
            },
          ),
          ListTile(
            title: const Text('العربية'),
            onTap: () {
              provider.setLocale(const Locale('ar'));
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }

  void _showResetConfirmation(BuildContext context, bool isArabic) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(isArabic ? 'تأكيد المسح؟' : 'Confirm Reset?'),
        content: Text(
          isArabic
              ? 'سيتم مسح كافة البيانات المسجلة!'
              : 'All recorded data will be deleted!',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(isArabic ? 'إلغاء' : 'Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              StorageService.instance.resetAllData();
              Navigator.pop(context);
            },
            child: Text(isArabic ? 'مسح الآن' : 'Reset Now'),
          ),
        ],
      ),
    );
  }
}
