import 'package:flutter/material.dart';

import '../ar_furniture/ar_session_screen.dart';
import '../catalog/furniture_catalog_screen.dart';
import '../catalog/furniture_detail_screen.dart';
import '../navigation/navigation_shell.dart';
import '../navigation/property_detail_screen.dart';
import '../navigation/property_list_screen.dart';
import '../virtual_tour/virtual_tour_screen.dart';

class AppRoutes {
  static const String home = '/';
  static const String propertyList = '/property-list';
  static const String propertyDetail = '/property-detail';
  static const String furnitureCatalog = '/furniture-catalog';
  static const String furnitureDetail = '/furniture-detail';
  static const String virtualTour = '/virtual-tour';
  static const String arSession = '/ar-session';

  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(builder: (_) => const NavigationShell());
      case propertyList:
        return MaterialPageRoute(builder: (_) => const PropertyListScreen());
      case propertyDetail:
        final propertyId = settings.arguments as String? ?? '';
        return MaterialPageRoute(
          builder: (_) => PropertyDetailScreen(propertyId: propertyId),
        );
      case furnitureCatalog:
        return MaterialPageRoute(builder: (_) => const FurnitureCatalogScreen());
      case furnitureDetail:
        return MaterialPageRoute(builder: (_) => const FurnitureDetailScreen());
      case virtualTour:
        final args = settings.arguments as Map<String, String>? ?? {};
        return MaterialPageRoute(
          builder: (_) => VirtualTourScreen(
            roomId: args['roomId'] ?? '',
            propertyId: args['propertyId'] ?? '',
          ),
        );
      case arSession:
        final furnitureName = settings.arguments as String?;
        return MaterialPageRoute(
          builder: (_) => ARSessionScreen(furnitureName: furnitureName),
        );
      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text('Route introuvable')),
          ),
        );
    }
  }
}
