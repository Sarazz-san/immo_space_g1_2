import 'package:flutter/material.dart';

import 'modules/integration/app_routes.dart';
import 'modules/integration/app_theme.dart';

void main() {
  runApp(const ImmoSpaceApp());
}

class ImmoSpaceApp extends StatelessWidget {
  const ImmoSpaceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ImmoSpace',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialRoute: AppRoutes.home,
      onGenerateRoute: AppRoutes.onGenerateRoute,
    );
  }
}
