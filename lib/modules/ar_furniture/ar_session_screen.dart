import 'package:flutter/material.dart';

import '../integration/app_theme.dart';

/// Placeholder – module RA (feat/ar-furniture) à compléter par le groupe.
class ARSessionScreen extends StatelessWidget {
  const ARSessionScreen({super.key, this.furnitureName});

  final String? furnitureName;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text(furnitureName ?? 'Réalité Augmentée'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.view_in_ar_rounded, size: 80, color: AppTheme.accentTeal),
              const SizedBox(height: 24),
              Text(
                furnitureName ?? 'Session RA',
                style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              const Text(
                'Détection de surface plane, placement 3D à l\'échelle 1:1,\nrotation et translation par gestes\n(placeholder – module feat/ar-furniture)',
                style: TextStyle(color: Colors.white70),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
