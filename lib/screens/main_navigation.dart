import 'package:flutter/material.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;
  late final PageController _pageController;

  late final List<_NavItemData> _navItems;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);

    _navItems = [
      _NavItemData(
        Icons.home_rounded,
        'Home',
        const Center(
          child: Text('Home Screen', style: TextStyle(color: Colors.white)),
        ),
      ),
      _NavItemData(
        Icons.calendar_today_rounded,
        'Planner',
        const Center(
          child: Text('Planner Screen', style: TextStyle(color: Colors.white)),
        ),
      ),
      _NavItemData(
        Icons.video_library_rounded,
        'Videos',
        const Center(
          child: Text('Videos Screen', style: TextStyle(color: Colors.white)),
        ),
      ),
      _NavItemData(
        Icons.fingerprint_rounded,
        'Tasbeeh',
        const Center(
          child: Text('Tasbeeh Screen', style: TextStyle(color: Colors.white)),
        ),
      ),
      _NavItemData(
        Icons.settings_rounded,
        'Settings',
        const Center(
          child: Text('Settings Screen', style: TextStyle(color: Colors.white)),
        ),
      ),
    ];
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onItemTapped(int index) {
    if (_currentIndex == index) return;
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOutSine,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0F0D),
      body: PageView(
        controller: _pageController,
        onPageChanged: (index) => setState(() => _currentIndex = index),
        physics: const NeverScrollableScrollPhysics(),
        children: _navItems.map((item) => item.screen).toList(),
      ),
      bottomNavigationBar: _buildCustomBottomNavBar(),
    );
  }

  Widget _buildCustomBottomNavBar() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF141B17),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.4),
            blurRadius: 25,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(_navItems.length, (index) {
              final item = _navItems[index];
              final bool isSelected = _currentIndex == index;

              return GestureDetector(
                onTap: () => _onItemTapped(index),
                behavior: HitTestBehavior.opaque,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? const Color(0xFF06402B).withOpacity(0.4)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AnimatedScale(
                        scale: isSelected ? 1.15 : 1.0,
                        duration: const Duration(milliseconds: 200),
                        child: Icon(
                          item.icon,
                          color: isSelected
                              ? const Color(0xFFD4AF37)
                              : const Color(0xFF6B7280),
                          size: 24,
                        ),
                      ),
                      const SizedBox(height: 4),
                      AnimatedOpacity(
                        opacity: isSelected ? 1.0 : 0.0,
                        duration: const Duration(milliseconds: 200),
                        child: Text(
                          item.label,
                          style: const TextStyle(
                            color: Color(0xFFD4AF37),
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _NavItemData {
  final IconData icon;
  final String label;
  final Widget screen;

  _NavItemData(this.icon, this.label, this.screen);
}
