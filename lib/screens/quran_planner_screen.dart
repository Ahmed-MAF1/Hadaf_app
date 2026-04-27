import 'package:flutter/material.dart';
import 'package:hadaf_app/services/l10n_extensions.dart';
import 'package:intl/intl.dart';
import '../l10n/app_localizations.dart';
import '../services/storage_service.dart';

class QuranPlannerScreen extends StatefulWidget {
  const QuranPlannerScreen({super.key});

  @override
  State<QuranPlannerScreen> createState() => _QuranPlannerScreenState();
}

class _QuranPlannerScreenState extends State<QuranPlannerScreen> {
  final StorageService _storage = StorageService.instance;
  final _formKey = GlobalKey<FormState>();

  int _targetKhatmas = 1;
  int _daysRemaining = 30;
  int _currentPage = 1;
  int _pagesPerDay = 0;
  bool _hasCalculated = false;

  final TextEditingController _khatmasController = TextEditingController();
  final TextEditingController _daysController = TextEditingController();
  final TextEditingController _currentPageController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadSavedData();
  }

  void _loadSavedData() {
    _currentPage = _storage.getCurrentPage();
    _currentPageController.text = _currentPage.toString();
    _khatmasController.text = '1';
    _daysController.text = '30';
  }

  void _calculatePlan() {
    if (_formKey.currentState!.validate()) {
      FocusScope.of(context).unfocus();

      setState(() {
        _targetKhatmas = int.parse(_khatmasController.text);
        _daysRemaining = int.parse(_daysController.text);
        _currentPage = int.parse(_currentPageController.text);

        final totalPagesNeeded = (_targetKhatmas * 604) - (_currentPage - 1);
        _pagesPerDay = (totalPagesNeeded / _daysRemaining).ceil();
        _hasCalculated = true;
      });

      _storage.setKhatmaGoal(_targetKhatmas);
      _storage.setCurrentPage(_currentPage);
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = context.loc;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return Scaffold(
      backgroundColor: const Color(0xFF0A0F0D),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A0F0D),
        elevation: 0,
        centerTitle: true,
        title: Text(
          loc.planYourKhatma,
          style: const TextStyle(color: Colors.white),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeaderCard(loc),
            const SizedBox(height: 24),
            _buildInputForm(loc),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _calculatePlan,
                icon: const Icon(Icons.calculate_rounded),
                label: Text(loc.calculateMyPlan),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFD4AF37),
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ),
            const SizedBox(height: 24),
            if (_hasCalculated)
              _buildResultsCard(loc, isArabic), 
            const SizedBox(height: 24),
            _buildTipsCard(loc),
          ],
        ),
      ),
    );
  }


  Widget _buildResultsCard(AppLocalizations loc, bool isArabic) {
    final completionDate = DateTime.now().add(Duration(days: _daysRemaining));
    final formattedDate = DateFormat('MMMM d, yyyy').format(completionDate);
    final pagesPerPrayer = (_pagesPerDay / 5)
        .ceil(); 

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF141B17),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: const Color(0xFFD4AF37).withOpacity(0.3),
          width: 1.5,
        ),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.check_circle_rounded,
                color: Color(0xFFD4AF37),
                size: 28,
              ),
              const SizedBox(width: 8),
              Text(
                loc.yourReadingPlan,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF06402B).withOpacity(0.2),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                Text(
                  loc.pagesPerDay,
                  style: const TextStyle(
                    color: Color(0xFF9CA3AF),
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '$_pagesPerDay',
                  style: const TextStyle(
                    color: Color(0xFFD4AF37),
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  loc.pagesDaily,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.7),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),
          Text(
            isArabic ? 'توزيع الصفحات على الصلوات:' : 'Pages per prayer:',
            style: const TextStyle(color: Colors.white70, fontSize: 13),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildPrayerChip(isArabic ? 'الفجر' : 'Fajr', pagesPerPrayer),
              _buildPrayerChip(isArabic ? 'الظهر' : 'Dhuhr', pagesPerPrayer),
              _buildPrayerChip(isArabic ? 'العصر' : 'Asr', pagesPerPrayer),
              _buildPrayerChip(isArabic ? 'المغرب' : 'Maghrib', pagesPerPrayer),
              _buildPrayerChip(isArabic ? 'العشاء' : 'Isha', pagesPerPrayer),
            ],
          ),
          const SizedBox(height: 24),

          Row(
            children: [
              Expanded(
                child: _buildResultDetail(
                  loc.totalPages,
                  '${_targetKhatmas * 604}',
                  Icons.menu_book_rounded,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildResultDetail(
                  loc.completion,
                  formattedDate,
                  Icons.event_available_rounded,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: _currentPage / (_targetKhatmas * 604),
              backgroundColor: const Color(0xFF0A0F0D),
              valueColor: const AlwaysStoppedAnimation<Color>(
                Color(0xFFD4AF37),
              ),
              minHeight: 8,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '${((_currentPage / (_targetKhatmas * 604)) * 100).toStringAsFixed(1)}% Complete',
            style: const TextStyle(color: Color(0xFF9CA3AF), fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _buildPrayerChip(String label, int pages) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(color: Color(0xFF9CA3AF), fontSize: 10),
        ),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: const Color(0xFFD4AF37).withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0xFFD4AF37).withOpacity(0.3)),
          ),
          child: Text(
            '$pages',
            style: const TextStyle(
              color: Color(0xFFD4AF37),
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ),
      ],
    );
  }


  Widget _buildHeaderCard(AppLocalizations loc) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF06402B), Color(0xFF0A4D33)],
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF06402B).withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(
                  Icons.calendar_month_rounded,
                  color: Colors.white,
                  size: 28,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      loc.planYourKhatma,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      loc.setGoals,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.8),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatItem(loc.totalPages, '604', Icons.menu_book_rounded),
                Container(
                  width: 1,
                  height: 40,
                  color: Colors.white.withOpacity(0.2),
                ),
                _buildStatItem(
                  loc.yourProgress,
                  '${_storage.getCurrentPage()}',
                  Icons.track_changes_rounded,
                ),
                Container(
                  width: 1,
                  height: 40,
                  color: Colors.white.withOpacity(0.2),
                ),
                _buildStatItem(
                  loc.completed,
                  '${_storage.getKhatmaCount()}',
                  Icons.emoji_events_rounded,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: const Color(0xFFD4AF37), size: 20),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 11),
        ),
      ],
    );
  }

  Widget _buildInputForm(AppLocalizations loc) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            loc.yourPlan,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          _buildTextField(
            _khatmasController,
            loc.targetKhatmas,
            loc.times,
            Icons.calendar_today_rounded,
          ),
          const SizedBox(height: 16),
          _buildTextField(
            _daysController,
            loc.daysToComplete,
            loc.days,
            Icons.flag_rounded,
          ),
          const SizedBox(height: 16),
          _buildTextField(
            _currentPageController,
            loc.currentPage,
            loc.page,
            Icons.bookmark_rounded,
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(
    TextEditingController controller,
    String label,
    String suffix,
    IconData icon,
  ) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.number,
      style: const TextStyle(color: Colors.white, fontSize: 18),
      decoration: InputDecoration(
        filled: true,
        fillColor: const Color(0xFF141B17),
        labelText: label,
        labelStyle: const TextStyle(color: Color(0xFF9CA3AF)),
        prefixIcon: Icon(icon, color: const Color(0xFFD4AF37)),
        suffixText: suffix,
        suffixStyle: TextStyle(color: Colors.white.withOpacity(0.5)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF2D3B32)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFD4AF37)),
        ),
      ),
      validator: (value) =>
          (value == null || value.isEmpty) ? 'Enter a valid number' : null,
    );
  }

  Widget _buildResultDetail(String label, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF1A221D),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(icon, color: const Color(0xFFD4AF37), size: 20),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(color: Color(0xFF9CA3AF), fontSize: 10),
          ),
        ],
      ),
    );
  }

  Widget _buildTipsCard(AppLocalizations loc) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF141B17),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFF2D3B32)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.lightbulb_rounded, color: Color(0xFFD4AF37)),
              const SizedBox(width: 8),
              Text(
                loc.tipsForSuccess,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildTipItem(loc.tip1),
          _buildTipItem(loc.tip2),
          _buildTipItem(loc.tip3),
          _buildTipItem(loc.tip4),
          _buildTipItem(loc.tip5),
        ],
      ),
    );
  }

  Widget _buildTipItem(String tip) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 6),
            width: 6,
            height: 6,
            decoration: const BoxDecoration(
              color: Color(0xFF06402B),
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              tip,
              style: const TextStyle(color: Color(0xFF9CA3AF), fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}
