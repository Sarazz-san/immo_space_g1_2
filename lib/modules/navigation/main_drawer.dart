import 'package:flutter/material.dart';

import '../integration/app_theme.dart';

class ImmoMainDrawer extends StatelessWidget {
  const ImmoMainDrawer({
    super.key,
    required this.onNavigate,
  });

  final void Function(String route) onNavigate;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppTheme.primaryBlue, Color(0xFF1A6BA8)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Align(
              alignment: Alignment.bottomLeft,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.home_work_rounded, color: Colors.white, size: 32),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'ImmoSpace',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text(
                    'Visite immersive & mobilier RA',
                    style: TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                ],
              ),
            ),
          ),
          _DrawerTile(
            icon: Icons.dashboard_rounded,
            title: 'Accueil & Dashboard',
            onTap: () => onNavigate('/'),
          ),
          _DrawerTile(
            icon: Icons.list_alt_rounded,
            title: 'Liste des biens',
            onTap: () => onNavigate('/property-list'),
          ),
          _DrawerTile(
            icon: Icons.chair_rounded,
            title: 'Catalogue mobilier 3D',
            onTap: () => onNavigate('/furniture-catalog'),
          ),
          const Divider(),
          _DrawerTile(
            icon: Icons.view_in_ar_rounded,
            title: 'Mode Réalité Augmentée',
            onTap: () => onNavigate('/ar-session'),
          ),
          _DrawerTile(
            icon: Icons.threesixty_rounded,
            title: 'Visite 360°',
            onTap: () => onNavigate('/virtual-tour'),
          ),
          const Spacer(),
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'ImmoSpace v1.0 – Phase I',
              style: TextStyle(color: AppTheme.textMuted, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}

class _DrawerTile extends StatelessWidget {
  const _DrawerTile({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: AppTheme.primaryBlue),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      onTap: () {
        Navigator.pop(context);
        onTap();
      },
    );
  }
}
