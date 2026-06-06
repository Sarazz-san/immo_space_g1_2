import 'package:flutter/material.dart';
import 'features/property_details/mocks/mock_interfaces.dart';
import 'features/property_details/mocks/property_mock_data.dart';
import 'features/property_details/screens/property_detail_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ImmoSpace',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0F4C81),
          primary: const Color(0xFF0F4C81),
          secondary: const Color(0xFF0D9488),
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: PropertyDetailScreen(
        property: mockProperty,
        navigationInterface: MockNavigation(),
        stateManagerInterface: MockStateManager(),
      ),
    );
  }
}
