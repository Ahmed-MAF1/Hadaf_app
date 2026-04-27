import 'package:flutter/material.dart';
import '../../services/database_helper.dart';

class QuranReadingScreen extends StatefulWidget {
  final dynamic surah;
  const QuranReadingScreen({super.key, required this.surah});

  @override
  State<QuranReadingScreen> createState() => _QuranReadingScreenState();
}

class _QuranReadingScreenState extends State<QuranReadingScreen> {
  bool _showTools = true;
  double _fontSize = 26.0;
  final ScrollController _scrollController = ScrollController();

  final ValueNotifier<double> _progressNotifier = ValueNotifier(0.0);

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_updateProgress);
  }

  void _updateProgress() {
    if (_scrollController.hasClients) {
      _progressNotifier.value =
          _scrollController.offset / _scrollController.position.maxScrollExtent;
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _progressNotifier.dispose();
    super.dispose();
  }

  String _cleanAyaText(String text) {
    return text.replaceAll(RegExp(r'\(\d+\)|\(\u0660-\u0669+\)'), '').trim();
  }

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark
          ? const Color(0xFF0A0F0D)
          : const Color(0xFFFDFBF3),
      appBar: _showTools ? _buildAppBar() : null,
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: Column(
          children: [
            if (_showTools) _buildSmoothProgressHeader(),
            Expanded(
              child: FutureBuilder<List<Map<String, dynamic>>>(
                future: DatabaseHelper().getSurahAyas(widget.surah.id),
                builder: (context, snapshot) {
                  if (!snapshot.hasData)
                    return const Center(
                      child: CircularProgressIndicator(
                        color: Color(0xFFD4AF37),
                      ),
                    );

                  final ayas = snapshot.data!;

                  return GestureDetector(
                    onTap: () => setState(() => _showTools = !_showTools),
                    child: ListView.builder(
                      controller: _scrollController,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 15,
                      ),
                      itemCount: ayas.length + 1,
                      itemBuilder: (context, index) {
                        if (index == 0) return _buildSurahHeader();

                        final aya = ayas[index - 1];
                        return _buildVerticalAyaItem(aya, isDark);
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVerticalAyaItem(Map<String, dynamic> aya, bool isDark) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Text(
            _cleanAyaText(aya['AYA']), 
            style: TextStyle(
              fontFamily: 'QuranFont',
              fontSize: _fontSize,
              color: isDark ? Colors.white : Colors.black87,
              height: 1.8,
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFFD4AF37), width: 1.5),
          ),
          child: Text(
            "${aya['AYA_num']}",
            style: const TextStyle(
              color: Color(0xFFD4AF37),
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 15),
        Divider(
          color: const Color(0xFFD4AF37).withOpacity(0.2),
          indent: 80,
          endIndent: 80,
        ),
      ],
    );
  }

  Widget _buildSmoothProgressHeader() {
    return ValueListenableBuilder<double>(
      valueListenable: _progressNotifier,
      builder: (context, progress, child) {

        double totalProgress =
            (((widget.surah.id - 1) / 114) + (progress / 114)) * 100;

        return Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 25),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.03),
            border: const Border(
              bottom: BorderSide(color: Color(0xFFD4AF37), width: 0.5),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _progressTile(
                "القرآن كاملاً",
                "${totalProgress.toStringAsFixed(1)}%",
              ),
              _progressTile(
                "سورة ${widget.surah.name}",
                "${(progress * 100).toStringAsFixed(1)}%",
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _progressTile(String label, String value) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey)),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFFD4AF37),
            fontSize: 15,
          ),
        ),
      ],
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      elevation: 0,
      backgroundColor: Colors.transparent,
      centerTitle: true,
      title: Text(
        widget.surah.name,
        style: const TextStyle(
          color: Color(0xFFD4AF37),
          fontWeight: FontWeight.bold,
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.add, color: Color(0xFFD4AF37)),
          onPressed: () => setState(() => _fontSize += 2),
        ),
        IconButton(
          icon: const Icon(Icons.remove, color: Color(0xFFD4AF37)),
          onPressed: () => setState(() => _fontSize -= 2),
        ),
      ],
    );
  }

  Widget _buildSurahHeader() {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      child: Column(
        children: [
          Text(
            "﴿ سُورَةُ ${widget.surah.name} ﴾",
            style: const TextStyle(
              fontSize: 28,
              color: Color(0xFFD4AF37),
              fontFamily: 'QuranFont',
            ),
          ),
          const SizedBox(height: 10),
          if (widget.surah.id != 1 && widget.surah.id != 9)
            const Text(
              "بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ",
              style: TextStyle(fontSize: 26, fontFamily: 'QuranFont'),
            ),
          const Divider(thickness: 1, color: Color(0xFFD4AF37)),
        ],
      ),
    );
  }
}
