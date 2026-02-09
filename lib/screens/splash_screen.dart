import 'package:flutter/material.dart';
import 'main_navigation.dart';
import '../l10n/app_localizations.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _ctrl = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 2),
  );
  late final AnimationController _textCtrl = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1500),
  );

  @override
  void initState() {
    super.initState();
    _startApp();
  }

  void _startApp() async {
    await _ctrl.forward();
    _textCtrl.forward();
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          pageBuilder: (_, __, ___) => const MainNavigation(),
          transitionsBuilder: (_, a, __, c) =>
              FadeTransition(opacity: a, child: c),
        ),
      );
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    _textCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: const Color(0xFF0A0F0D),
      body: Container(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: const Alignment(0, -0.3),
            radius: 0.8,
            colors: [
              const Color(0xFF06402B).withOpacity(0.3),
              const Color(0xFF0A0F0D),
            ],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ScaleTransition(
                scale: CurvedAnimation(
                  parent: _ctrl,
                  curve: const Interval(0, 0.6, curve: Curves.elasticOut),
                ),
                child: FadeTransition(
                  opacity: CurvedAnimation(
                    parent: _ctrl,
                    curve: const Interval(0, 0.4),
                  ),
                  child: AnimatedBuilder(
                    animation: _ctrl,
                    builder: (context, _) {
                      double v = Tween(
                        begin: 0.3,
                        end: 1.0,
                      ).animate(_ctrl).value;
                      return Container(
                        width: 150,
                        height: 150,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            colors: [
                              const Color(0xFFD4AF37).withOpacity(v),
                              const Color(0xFF06402B),
                            ],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(
                                0xFFD4AF37,
                              ).withOpacity(0.3 * v),
                              blurRadius: 40,
                              spreadRadius: 10,
                            ),
                          ],
                        ),
                        child: Icon(
                          Icons.menu_book_rounded,
                          size: 70,
                          color: Colors.white.withOpacity(v),
                        ),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 40),
              AnimatedBuilder(
                animation: _textCtrl,
                builder: (context, child) => Transform.translate(
                  offset: Offset(
                    0,
                    Tween(begin: 50.0, end: 0.0)
                        .animate(
                          CurvedAnimation(
                            parent: _textCtrl,
                            curve: Curves.easeOutCubic,
                          ),
                        )
                        .value,
                  ),
                  child: Opacity(
                    opacity: CurvedAnimation(
                      parent: _textCtrl,
                      curve: const Interval(0.2, 0.8),
                    ).value,
                    child: child,
                  ),
                ),
                child: Column(
                  children: [
                    Text(
                      l10n.appName,
                      style: const TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 12,
                        color: Colors.white,
                        shadows: [
                          Shadow(color: Color(0xFFD4AF37), blurRadius: 20),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    const _Badge(),
                  ],
                ),
              ),
              const SizedBox(height: 60),
              FadeTransition(
                opacity: _textCtrl,
                child: const SizedBox(
                  width: 120,
                  child: LinearProgressIndicator(
                    backgroundColor: Color(0xFF1A221D),
                    valueColor: AlwaysStoppedAnimation(Color(0xFFD4AF37)),
                    borderRadius: BorderRadius.all(Radius.circular(4)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFF06402B)),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        l10n.tagline,
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 12, color: Color(0xFF9CA3AF)),
      ),
    );
  }
}
