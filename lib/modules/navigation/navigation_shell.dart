import 'package:flutter/material.dart';

import '../catalog/furniture_catalog_screen.dart';
import 'bottom_nav_bar.dart';
import 'dashboard_screen.dart';
import 'main_drawer.dart';
import 'property_list_screen.dart';

class NavigationShell extends StatefulWidget {
  const NavigationShell({super.key, this.initialIndex = 0});

  final int initialIndex;

  @override
  State<NavigationShell> createState() => _NavigationShellState();
}

class _NavigationShellState extends State<NavigationShell> {
  late int _currentIndex;
  final _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
  }

  void _onNavTap(int index) {
    if (index == 3) {
      _scaffoldKey.currentState?.openDrawer();
      return;
    }
    setState(() => _currentIndex = index);
  }

  void _navigateFromDrawer(String route) {
    switch (route) {
      case '/':
        setState(() => _currentIndex = 0);
      case '/property-list':
        setState(() => _currentIndex = 1);
      case '/furniture-catalog':
        setState(() => _currentIndex = 2);
      default:
        Navigator.pushNamed(context, route);
    }
  }

  Widget _buildBody() {
    switch (_currentIndex) {
      case 0:
        return DashboardScreen(onViewAll: () => setState(() => _currentIndex = 1));
      case 1:
        return const PropertyListScreen();
      case 2:
        return const FurnitureCatalogScreen();
      default:
        return const DashboardScreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    final showFab = _currentIndex == 0;

    return Scaffold(
      key: _scaffoldKey,
      drawer: ImmoMainDrawer(onNavigate: _navigateFromDrawer),
      body: _buildBody(),
      bottomNavigationBar: ImmoBottomNavBar(
        currentIndex: _currentIndex == 3 ? 0 : _currentIndex,
        onTap: _onNavTap,
      ),
      floatingActionButton: showFab
          ? FloatingActionButton.extended(
              onPressed: () => Navigator.pushNamed(context, '/furniture-catalog'),
              icon: const Icon(Icons.view_in_ar_rounded),
              label: const Text('Catalogue RA'),
            )
          : null,
    );
  }
}
