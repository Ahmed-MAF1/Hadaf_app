import 'package:flutter/material.dart';
import '../../data/quran_data.dart';
import '../../services/storage_service.dart';
import 'quran_reading_screen.dart';

class QuranAyasScreen extends StatefulWidget {
  const QuranAyasScreen({super.key});

  @override
  State<QuranAyasScreen> createState() => _QuranAyasScreenState();
}

class _QuranAyasScreenState extends State<QuranAyasScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    bool isArabic = Localizations.localeOf(context).languageCode == 'ar';
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(isArabic ? 'القرآن الكريم - آيات' : 'Holy Quran - Ayas'),
        centerTitle: true,
        leading: const BackButton(),
      ),
      body: Column(
        children: [
          _buildHeader(isArabic, isDark),

          _buildSearchSection(isArabic, isDark),

          TabBar(
            controller: _tabController,
            indicatorColor: const Color(0xFFD4AF37), 
            labelColor: const Color(0xFFD4AF37),
            unselectedLabelColor: Colors.grey,
            tabs: [
              Tab(text: isArabic ? 'سورة' : 'Surah'),
              Tab(text: isArabic ? 'جزء' : 'Juz'),
              Tab(text: isArabic ? 'ختمات' : 'Khatma'),
            ],
          ),

          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildSurahList(isArabic, isDark),
                _buildJuzList(isArabic),
                _buildKhatmaList(isArabic),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(bool isArabic, bool isDark) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E1E) : Colors.grey[200],
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          const Text('📖', style: TextStyle(fontSize: 50)),
          const SizedBox(height: 10),
          const Text(
            '﷽',
            style: TextStyle(fontSize: 24, color: Color(0xFFD4AF37)),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.bookmark),
            label: Text(isArabic ? 'متابعة القراءة' : 'Continue Reading'),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2D3B32),
              minimumSize: const Size(double.infinity, 45),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchSection(bool isArabic, bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: isArabic
                    ? 'ابحث عن كلمة في القرآن'
                    : 'Search in Quran',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: isDark ? const Color(0xFF1E1E1E) : Colors.grey[100],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          _buildFilterChip(isArabic ? 'الآية' : 'Aya'),
          const SizedBox(width: 4),
          _buildFilterChip(isArabic ? 'الصفحة' : 'Page'),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey[800],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: const TextStyle(color: Colors.white, fontSize: 12),
      ),
    );
  }

  Widget _buildSurahList(bool isArabic, bool isDark) {
    return ListView.separated(
      padding: const EdgeInsets.symmetric(vertical: 10),
      itemCount: QuranData.surahs.length,
      separatorBuilder: (context, index) =>
          Divider(color: isDark ? Colors.white10 : Colors.black12),
      itemBuilder: (context, index) {
        final surah = QuranData.surahs[index];
        bool isBookmarked =
            (surah.id == 4); 

        return ListTile(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => QuranReadingScreen(surah: surah),
              ),
            );
          },
          leading: Stack(
            alignment: Alignment.center,
            children: [
              Icon(
                Icons.star_border_outlined,
                color: Colors.grey[600],
                size: 40,
              ),
              Text(
                surah.id.toString(),
                style: TextStyle(
                  fontSize: 12,
                  color: isDark ? Colors.white : Colors.black,
                ),
              ),
            ],
          ),
          title: Text(
            isArabic ? surah.name : surah.englishName,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          subtitle: Text(
            "${surah.type} • ${surah.ayasCount} ${isArabic ? 'آيات' : 'Ayas'}",
            style: const TextStyle(color: Colors.grey, fontSize: 13),
          ),
          trailing: isBookmarked
              ? const Icon(Icons.bookmark, color: Colors.blue, size: 28)
              : const Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: Colors.grey,
                ),
        );
      },
    );
  }

  Widget _buildJuzList(bool isArabic) {
    return ListView.builder(
      itemCount: 30,
      itemBuilder: (context, index) {
        return ListTile(
          title: Text(isArabic ? 'الجزء ${index + 1}' : 'Juz ${index + 1}'),
          trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          onTap: () {},
        );
      },
    );
  }

  Widget _buildKhatmaList(bool isArabic) {
    int lastPage = StorageService.instance.getCurrentPage();
    int khatmaCount = StorageService.instance.getKhatmaCount();

    return Center(
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.auto_stories_rounded,
              size: 80,
              color: Color(0xFFD4AF37),
            ),
            const SizedBox(height: 24),

            Text(
              isArabic ? "أنت الآن في الصفحة رقم:" : "Current Page:",
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 8),
            Text(
              "$lastPage",
              style: const TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: Color(0xFFD4AF37),
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton.icon(
              onPressed: () {
              },
              icon: const Icon(Icons.play_arrow_rounded),
              label: Text(isArabic ? "متابعة القراءة" : "Continue Reading"),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFD4AF37),
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 15,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),

            const SizedBox(height: 40),

            Container(
              padding: const EdgeInsets.all(16),
              margin: const EdgeInsets.symmetric(horizontal: 40),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.05),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.emoji_events_outlined, color: Colors.amber),
                  const SizedBox(width: 10),
                  Text(
                    isArabic
                        ? "إجمالي الختمات المكتملة: $khatmaCount"
                        : "Total Completed Khatmas: $khatmaCount",
                    style: const TextStyle(fontSize: 14),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
