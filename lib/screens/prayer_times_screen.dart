import 'package:flutter/material.dart';
import 'package:adhan/adhan.dart';
import 'package:intl/intl.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';
import '../services/storage_service.dart';
class PrayerTimesScreen extends StatefulWidget {
  const PrayerTimesScreen({super.key});

  @override
  State<PrayerTimesScreen> createState() => _PrayerTimesScreenState();
}

class _PrayerTimesScreenState extends State<PrayerTimesScreen> {
  int _preMinutes = StorageService.instance.getPreNotificationMinutes();
  
  @override
  void initState() {
    super.initState();
    _requestNotificationPermission();
  }

  Future<void> _requestNotificationPermission() async {
    if (await Permission.notification.isDenied) {
      await Permission.notification.request();
    }
  }

  @override
  Widget build(BuildContext context) {
    bool isArabic = Localizations.localeOf(context).languageCode == 'ar';
    bool isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: isDarkMode
                ? [
                    const Color(0xFF0D1410),
                    const Color(0xFF050505),
                  ] 
                : [
                    Colors.green.shade50,
                    Colors.white,
                  ], 
          ),
        ),
        child: FutureBuilder<Position>(
          future: Geolocator.getCurrentPosition(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return Center(
                child: CircularProgressIndicator(
                  color: Theme.of(context).primaryColor,
                ),
              );
            }

            final coords = Coordinates(
              snapshot.data!.latitude,
              snapshot.data!.longitude,
            );
            final params = CalculationMethod.egyptian.getParameters();
            params.madhab = Madhab.shafi;
            final prayerTimes = PrayerTimes.today(coords, params);

            var nextPrayer = prayerTimes.nextPrayer();
            var nextTime = prayerTimes.timeForPrayer(nextPrayer);

            if (nextPrayer == Prayer.none ||
                DateTime.now().isAfter(
                  prayerTimes.isha.add(const Duration(minutes: 30)),
                )) {
              final tomorrowDate = DateTime.now().add(const Duration(days: 1));
              final tomorrowPrayerTimes = PrayerTimes(
                coords,
                DateComponents.from(tomorrowDate),
                params,
              );

              nextPrayer = Prayer.fajr;
              nextTime = tomorrowPrayerTimes.fajr;
            }

            return CustomScrollView(
              slivers: [
                SliverAppBar(
                  expandedHeight: 300, 
                  floating: false,
                  pinned: true,
                  backgroundColor: isDarkMode
                      ? const Color(0xFF0D1410)
                      : Colors.green.shade700,
                  flexibleSpace: FlexibleSpaceBar(
                    background: _buildHeroCard(
                      nextPrayer,
                      nextTime,
                      isArabic,
                      isDarkMode,
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 25,
                  ),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      _buildPrayerRow(
                        isArabic ? 'الفجر' : 'Fajr',
                        prayerTimes.fajr,
                        Icons.wb_twilight_rounded,
                        isDarkMode,
                      ),
                      _buildPrayerRow(
                        isArabic ? 'الشروق' : 'Sunrise',
                        prayerTimes.sunrise,
                        Icons.wb_sunny_outlined,
                        isDarkMode,
                      ),
                      _buildPrayerRow(
                        isArabic ? 'الظهر' : 'Dhuhr',
                        prayerTimes.dhuhr,
                        Icons.wb_sunny_rounded,
                        isDarkMode,
                      ),
                      _buildPrayerRow(
                        isArabic ? 'العصر' : 'Asr',
                        prayerTimes.asr,
                        Icons.filter_drama_rounded,
                        isDarkMode,
                      ),
                      _buildPrayerRow(
                        isArabic ? 'المغرب' : 'Maghrib',
                        prayerTimes.maghrib,
                        Icons.nights_stay_rounded,
                        isDarkMode,
                      ),
                      _buildPrayerRow(
                        isArabic ? 'العشاء' : 'Isha',
                        prayerTimes.isha,
                        Icons.dark_mode_rounded,
                        isDarkMode,
                      ),
                    ]),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeroCard(
    Prayer next,
    DateTime? time,
    bool isArabic,
    bool isDarkMode,
  ) {
    if (time == null) return const SizedBox();
    final diff = time.difference(DateTime.now());

    // حساب وقت التنبيه المسبق
    final preNoticeTime = time.subtract(Duration(minutes: _preMinutes));

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isDarkMode
              ? [const Color(0xFF06402B).withOpacity(0.8), Colors.transparent]
              : [Colors.green.shade800.withOpacity(0.9), Colors.transparent],
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 50),
          Text(
            isArabic
                ? 'الصلاة القادمة: ${_getPrayerName(next, isArabic)}'
                : 'Next: ${_getPrayerName(next, isArabic)}',
            style: TextStyle(
              color: isDarkMode ? const Color(0xFFD4AF37) : Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            DateFormat.jm().format(time),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 52,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.alarm,
                size: 16,
                color: isDarkMode ? Colors.white70 : Colors.white,
              ),
              const SizedBox(width: 5),
              Text(
                isArabic
                    ? 'تنبيه مسبق: ${DateFormat.jm().format(preNoticeTime)}'
                    : 'Pre-alarm: ${DateFormat.jm().format(preNoticeTime)}',
                style: const TextStyle(color: Colors.white, fontSize: 13),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            decoration: BoxDecoration(
              color: isDarkMode
                  ? Colors.white.withOpacity(0.1)
                  : Colors.black.withOpacity(0.2),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Text(
              isArabic
                  ? 'متبقي ${diff.inHours}س و ${diff.inMinutes % 60}د'
                  : 'Remaining: ${diff.inHours}h ${diff.inMinutes % 60}m',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPrayerRow(
    String name,
    DateTime time,
    IconData icon,
    bool isDarkMode,
  ) {
    bool isPast = time.isBefore(DateTime.now());
    Color mainColor = isDarkMode
        ? const Color(0xFFD4AF37)
        : Colors.green.shade700;

    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDarkMode
            ? (isPast
                  ? Colors.white.withOpacity(0.02)
                  : Colors.white.withOpacity(0.07))
            : (isPast ? Colors.grey.shade200 : Colors.white),
        borderRadius: BorderRadius.circular(25),
        boxShadow: !isDarkMode && !isPast
            ? [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 10,
                  offset: Offset(0, 5),
                ),
              ]
            : [],
        border: Border.all(
          color: isPast ? Colors.transparent : mainColor.withOpacity(0.4),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icon, color: isPast ? Colors.grey : mainColor),
              const SizedBox(width: 18),
              Text(
                name,
                style: TextStyle(
                  color: isPast
                      ? Colors.grey
                      : (isDarkMode ? Colors.white : Colors.black87),
                  fontSize: 18,
                  fontWeight: isPast ? FontWeight.normal : FontWeight.bold,
                ),
              ),
            ],
          ),
          Text(
            DateFormat.jm().format(time),
            style: TextStyle(
              color: isPast
                  ? Colors.grey
                  : (isDarkMode ? Colors.white70 : Colors.black54),
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  String _getPrayerName(Prayer prayer, bool isArabic) {
    switch (prayer) {
      case Prayer.fajr:
        return isArabic ? 'الفجر' : 'Fajr';
      case Prayer.dhuhr:
        return isArabic ? 'الظهر' : 'Dhuhr';
      case Prayer.asr:
        return isArabic ? 'العصر' : 'Asr';
      case Prayer.maghrib:
        return isArabic ? 'المغرب' : 'Maghrib';
      case Prayer.isha:
        return isArabic ? 'العشاء' : 'Isha';
      default:
        return '';
    }
  }
}
