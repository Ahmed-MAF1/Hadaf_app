import 'package:flutter/material.dart';
import 'tasbeeh_screen.dart';
import 'prayer_times_screen.dart';
import 'islamics/quran_ayas_screen.dart';

class IslamicsScreen extends StatelessWidget {
  const IslamicsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> categories = [
      {
        'icon': '📖',
        'title': 'القرآن الكريم - آيات',
        'titleEn': 'Quran - Ayas',
      },
      {
        'icon': '📄',
        'title': 'القرآن الكريم - صفحات',
        'titleEn': 'Quran - Pages',
      },
      {
        'icon': '🔊',
        'title': 'تلاوة القرآن الكريم',
        'titleEn': 'Quran Recitation',
      },
      {'icon': '🔍', 'title': 'البحث في القرآن', 'titleEn': 'Quran Search'},
      {'icon': '📋', 'title': 'مسجل العبادات', 'titleEn': 'Worship Tracker'},
      {
        'icon': '✨',
        'title': 'أسماء الله الحسنى',
        'titleEn': '99 Names of Allah',
      },
      {
        'icon': '📜',
        'title': 'الأحاديث النبوية',
        'titleEn': 'Prophetic Hadiths',
      },
      {'id': 'tasbeeh', 'icon': '📿', 'title': 'المسبحة', 'titleEn': 'Tasbih'},
      {'icon': '🙏', 'title': 'أدعية وأذكار', 'titleEn': 'Duas & Azkar'},
      {'icon': '🕒', 'title': 'أوقات الصلاة', 'titleEn': 'Prayer Times'},
      {'icon': '🕋', 'title': 'اتجاه القبلة', 'titleEn': 'Qibla Direction'},
      {'icon': '📺', 'title': 'فيديوهات إسلامية', 'titleEn': 'Islamic Videos'},
      {'icon': '🌾', 'title': 'حاسبة الزكاة', 'titleEn': 'Zakat Calculator'},
      {'icon': '🔇', 'title': 'إزالة إعلانات التطبيق', 'titleEn': 'Remove Ads'},
      {'icon': '❤️', 'title': 'صدقة جارية', 'titleEn': 'Sadaqah Jariyah'},
    ];

    bool isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return Scaffold(
      appBar: AppBar(
        title: Text(isArabic ? 'إسلاميات' : 'Islamics'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4, 
            childAspectRatio: 0.7, 
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemCount: categories.length,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                final titleEn = categories[index]['titleEn'];

                if (titleEn == 'Quran - Ayas') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const QuranAyasScreen(),
                    ),
                  );
                }
                // ربط المسبحة
                else if (titleEn == 'Tasbih') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const TasbeehScreen(),
                    ),
                  );
                }
                else if (titleEn == 'Prayer Times') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const PrayerTimesScreen(),
                    ),
                  );
                }
              },
              child: _buildCategoryItem(
                context,
                categories[index][isArabic ? 'title' : 'titleEn'],
                categories[index]['icon'],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildCategoryItem(BuildContext context, String title, String icon) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      children: [
        Container(
          height: 65,
          width: 65,
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF1E1E1E) : Colors.grey[200],
            borderRadius: BorderRadius.circular(15),
          ),
          child: Center(
            child: Text(icon, style: const TextStyle(fontSize: 30)),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          title,
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: isDark ? Colors.white70 : Colors.black87,
          ),
        ),
      ],
    );
  }
}
