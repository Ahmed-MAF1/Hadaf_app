import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:confetti/confetti.dart';
import '../services/storage_service.dart';
import '../services/l10n_extensions.dart';
import '../models/tasbeeh_model.dart';

class TasbeehScreen extends StatefulWidget {
  const TasbeehScreen({super.key});

  @override
  State<TasbeehScreen> createState() => _TasbeehScreenState();
}

class _TasbeehScreenState extends State<TasbeehScreen>
    with TickerProviderStateMixin {
  final StorageService _storage = StorageService.instance;
  late ConfettiController _confettiController;
  late AnimationController _tapAnimationController;

  List<TasbeehModel> _tasbeehList = [];
  int _selectedIndex = 0;
  int _currentCount = 0;
  bool _isCompleted = false;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(
      duration: const Duration(seconds: 3),
    );
    _tapAnimationController = AnimationController(
      duration: const Duration(milliseconds: 100),
      vsync: this,
    );
    _loadTasbeehData();
  }

  @override
  void dispose() {
    _confettiController.dispose();
    _tapAnimationController.dispose();
    super.dispose();
  }

  void _loadTasbeehData() {
    _tasbeehList = _storage.getAllTasbeeh();
    if (_tasbeehList.isNotEmpty) {
      _currentCount = _tasbeehList[_selectedIndex].currentCount;
      _isCompleted = _tasbeehList[_selectedIndex].isCompleted;
    }
    setState(() {});
  }

  void _onTasbeehChanged(int index) {
    setState(() {
      _selectedIndex = index;
      _currentCount = _tasbeehList[index].currentCount;
      _isCompleted = _tasbeehList[index].isCompleted;
    });
  }

  Future<void> _incrementCounter() async {
    if (_isCompleted) return;

    await HapticFeedback.mediumImpact();
    _tapAnimationController.forward().then(
      (_) => _tapAnimationController.reverse(),
    );

    setState(() {
      _currentCount++;
      _tasbeehList[_selectedIndex].currentCount = _currentCount;
      if (_currentCount >= _tasbeehList[_selectedIndex].targetCount) {
        _isCompleted = true;
        _confettiController.play();
        _showCompletionDialog();
      }
    });
    await _storage.updateTasbeehCount(
      _tasbeehList[_selectedIndex].id,
      _currentCount,
    );
  }

  void _showCompletionDialog() {
    final currentTasbeeh = _tasbeehList[_selectedIndex];
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF141B17),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: const BorderSide(color: Color(0xFFD4AF37), width: 2),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.check_circle_rounded,
              color: Color(0xFFD4AF37),
              size: 60,
            ),
            const SizedBox(height: 16),
            Text(
              context.loc.mashaAllah,
              style: const TextStyle(
                color: Color(0xFFD4AF37),
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '${context.loc.completed} ${currentTasbeeh.targetCount} ${context.loc.from} ${getTasbeehName(currentTasbeeh)}', // هنا التغيير              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white, fontSize: 16),
            ),
          ],
        ),
        actions: [
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFD4AF37),
                foregroundColor: Colors.black,
              ),
              onPressed: () {
                Navigator.pop(context);
                _resetLogic();
              },
              child: Text(context.loc.startAgain),
            ),
          ),
        ],
      ),
    );
  }

  void _resetCounter() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF141B17),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          context.loc.resetCounter,
          style: const TextStyle(color: Colors.white),
        ),
        content: Text(
          context.loc.resetConfirm,
          style: const TextStyle(color: Color(0xFF9CA3AF)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              context.loc.cancel,
              style: const TextStyle(color: Color(0xFF9CA3AF)),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              _resetLogic();
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red.withOpacity(0.8),
            ),
            child: Text(context.loc.reset),
          ),
        ],
      ),
    );
  }

  void _resetLogic() {
    setState(() {
      _currentCount = 0;
      _isCompleted = false;
      _tasbeehList[_selectedIndex].reset();
    });
    _storage.resetTasbeeh(_tasbeehList[_selectedIndex].id);
  }

  String getTasbeehName(TasbeehModel model) {
    switch (model.id) {
      case '1':
        return context.loc.subhanAllah;
      case '2':
        return context.loc.alhamdulillah;
      case '3':
        return context.loc.allahuAkbar;
      case '4':
        return context.loc.laIlahaIllallah;
      default:
        return model.name;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_tasbeehList.isEmpty) {
      return const Scaffold(
        backgroundColor: Color(0xFF0A0F0D),
        body: Center(
          child: CircularProgressIndicator(color: Color(0xFFD4AF37)),
        ),
      );
    }

    final currentTasbeeh = _tasbeehList[_selectedIndex];
    final progress = (_currentCount / currentTasbeeh.targetCount).clamp(
      0.0,
      1.0,
    );

    return Scaffold(
      backgroundColor: const Color(0xFF0A0F0D),
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: const Alignment(0, -0.2),
                radius: 0.8,
                colors: [
                  const Color(0xFF06402B).withOpacity(0.2),
                  const Color(0xFF0A0F0D),
                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirectionality: BlastDirectionality.explosive,
              colors: const [
                Color(0xFFD4AF37),
                Color(0xFF06402B),
                Colors.white,
              ],
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        context.loc.digitalTasbeeh,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      IconButton(
                        onPressed: _resetCounter,
                        icon: const Icon(
                          Icons.refresh_rounded,
                          color: Color(0xFFD4AF37),
                        ),
                      ),
                    ],
                  ),
                ),
                _buildTasbeehSelector(),
                const Spacer(),
                _buildCounterDisplay(currentTasbeeh, progress),
                const Spacer(),
                _buildTapArea(),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTasbeehSelector() {
    return Container(
      height: 50,
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _tasbeehList.length,
        itemBuilder: (context, index) {
          final isSelected = index == _selectedIndex;
          return GestureDetector(
            onTap: () => _onTasbeehChanged(index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.only(right: 10),
              padding: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color(0xFF06402B)
                    : const Color(0xFF141B17),
                borderRadius: BorderRadius.circular(25),
                border: Border.all(
                  color: isSelected
                      ? const Color(0xFFD4AF37)
                      : const Color(0xFF2D3B32),
                  width: isSelected ? 2 : 1,
                ),
              ),
              child: Center(
                child: Text(
                  getTasbeehName(_tasbeehList[index]),
                  style: TextStyle(
                    color: isSelected ? Colors.white : const Color(0xFF9CA3AF),
                    fontWeight: isSelected
                        ? FontWeight.w600
                        : FontWeight.normal,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildCounterDisplay(TasbeehModel tasbeeh, double progress) {
    return Column(
      children: [
        Text(
          tasbeeh.arabicText,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 36,
            fontFamily: 'Amiri',
            height: 1.5,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 30),
        Stack(
          alignment: Alignment.center,
          children: [
            SizedBox(
              width: 200,
              height: 200,
              child: CircularProgressIndicator(
                value: progress,
                strokeWidth: 8,
                backgroundColor: const Color(0xFF1A221D),
                valueColor: AlwaysStoppedAnimation<Color>(
                  _isCompleted
                      ? const Color(0xFFD4AF37)
                      : const Color(0xFF06402B),
                ),
              ),
            ),
            Container(
              width: 170,
              height: 170,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF141B17), Color(0xFF0D1410)],
                ),
                shape: BoxShape.circle,
                border: Border.all(
                  color: _isCompleted
                      ? const Color(0xFFD4AF37).withOpacity(0.5)
                      : const Color(0xFF2D3B32),
                  width: 2,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '$_currentCount',
                    style: TextStyle(
                      color: _isCompleted
                          ? const Color(0xFFD4AF37)
                          : Colors.white,
                      fontSize: 56,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '${context.loc.from} ${tasbeeh.targetCount}',
                    style: const TextStyle(
                      color: Color(0xFF9CA3AF),
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Text(
          '${(progress * 100).toInt()}% ${context.loc.complete}',
          style: TextStyle(
            color: _isCompleted
                ? const Color(0xFFD4AF37)
                : const Color(0xFF9CA3AF),
            fontSize: 14,
          ),
        ),
      ],
    );
  }

  Widget _buildTapArea() {
    return GestureDetector(
      onTap: _incrementCounter,
      child: AnimatedBuilder(
        animation: _tapAnimationController,
        builder: (context, child) {
          final scale = 1.0 - (_tapAnimationController.value * 0.05);
          return Transform.scale(
            scale: scale,
            child: Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: const Color(0xFFD4AF37).withOpacity(0.3),
                  width: 2,
                ),
              ),
              child: Center(
                child: Container(
                  width: 180,
                  height: 180,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF06402B), Color(0xFF0A4D33)],
                    ),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF06402B).withOpacity(0.4),
                        blurRadius: 30,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.touch_app_rounded,
                        color: Colors.white,
                        size: 40,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        context.loc.tap,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 2,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
