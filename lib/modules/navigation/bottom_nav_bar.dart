import 'package:flutter/material.dart';

import '../integration/app_theme.dart';

class ImmoBottomNavBar extends StatelessWidget {
  const ImmoBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  static const _items = [
    (icon: Icons.home_rounded, label: 'Accueil'),
    (icon: Icons.apartment_rounded, label: 'Biens'),
    (icon: Icons.chair_rounded, label: 'Catalogue'),
    (icon: Icons.menu_rounded, label: 'Menu'),
  ];

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: currentIndex,
      onDestinationSelected: onTap,
      backgroundColor: Colors.white,
      indicatorColor: AppTheme.primaryBlue.withValues(alpha: 0.12),
      destinations: [
        for (final item in _items)
          NavigationDestination(
            icon: Icon(item.icon, color: AppTheme.textMuted),
            selectedIcon: Icon(item.icon, color: AppTheme.primaryBlue),
            label: item.label,
          ),
      ],
    );
  }
}
