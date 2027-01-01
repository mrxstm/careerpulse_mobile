import 'package:careerpulse_mobile/core/theme/app_colors.dart';
import 'package:careerpulse_mobile/features/analyze/views/analyze_screen.dart';
import 'package:careerpulse_mobile/features/home/views/home_screen.dart';
import 'package:careerpulse_mobile/features/profile/views/profile_screen.dart';
import 'package:careerpulse_mobile/features/roadmap/views/roadmap_screen.dart';
import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';

class MainNavigation extends StatefulWidget {
  const new({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;

  // Navigation pages
  List<Widget> get _pages => [
    HomeScreen(
      onAnalyzeTap: () {
        setState(() {
          _selectedIndex = 1;
        });
      },
      onRoadmapTap: () {
        setState(() {
          _selectedIndex = 2;
        });
      },
    ),
    const AnalyzeScreen(),
    const RoadmapScreen(),
    const ProfileScreen(),
  ];

  // Navigation items
  static const List<_NavigationItem> _navigationItems = [
    _NavigationItem(
      label: 'Home',
      icon: 'assets/icons/home.svg',
      selectedIcon: 'assets/icons/home_selected.svg',
    ),
    _NavigationItem(
      label: 'Analyze',
      icon: 'assets/icons/analyze.svg',
      selectedIcon: 'assets/icons/analyze_selected.svg',
    ),
    _NavigationItem(
      label: 'Roadmap',
      icon: 'assets/icons/roadmap.svg',
      selectedIcon: 'assets/icons/roadmap_selected.svg',
    ),
    _NavigationItem(
      label: 'Profile',
      icon: 'assets/icons/profile.svg',
      selectedIcon: 'assets/icons/profile_selected.svg',
    ),
  ];

  Widget _buildDestination(BuildContext context, int index) {
    final item = _navigationItems[index];
    final isSelected = _selectedIndex == index;

    final primaryColor = Theme.of(context).colorScheme.primary;

    return Expanded(
      child: InkWell(
        onTap: () {
          setState(() {
            _selectedIndex = index;
          });
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Icon
              SvgPicture.asset(
                isSelected ? item.selectedIcon : item.icon,
                width: 24,
                height: 24,
              ),

              const SizedBox(height: 6),

              // Label
              Text(
                item.label,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: isSelected ? primaryColor : AppColors.unselectedItem,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                ),
              ),

              const SizedBox(height: 6),

              // Underline indicator
              AnimatedContainer(
                duration: const Duration(milliseconds: 400),
                curve: Curves.easeOut,
                width: isSelected ? 24 : 0,
                height: 3,
                decoration: BoxDecoration(
                  color: isSelected ? primaryColor : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
          child: IndexedStack(index: _selectedIndex, children: _pages),
        ),
      ),
      bottomNavigationBar: ColoredBox(
        color: Theme.of(context).scaffoldBackgroundColor,
        child: SafeArea(
          top: false,
          child: Row(
            children: List.generate(
              _navigationItems.length,
              (index) => _buildDestination(context, index),
            ),
          ),
        ),
      ),
    );
  }
}

// Navigation item model

class _NavigationItem {
  const _NavigationItem({
    required this.label,
    required this.icon,
    required this.selectedIcon,
  });

  final String label;
  final String icon;
  final String selectedIcon;
}
