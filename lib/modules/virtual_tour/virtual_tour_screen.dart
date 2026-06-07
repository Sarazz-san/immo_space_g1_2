import 'package:flutter/material.dart';

import '../../mocks/mock_data.dart';
import '../integration/app_theme.dart';

/// Placeholder – module RV (feat/virtual-tour) à compléter par le groupe.
class VirtualTourScreen extends StatelessWidget {
  const VirtualTourScreen({
    super.key,
    required this.roomId,
    required this.propertyId,
  });

  final String roomId;
  final String propertyId;

  @override
  Widget build(BuildContext context) {
    final property = mockProperties.where((p) => p.id == propertyId).firstOrNull;
    final room = property?.rooms.where((r) => r.id == roomId).firstOrNull;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text(room?.name ?? 'Visite 360°'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.threesixty, size: 80, color: AppTheme.accentTeal),
              const SizedBox(height: 24),
              Text(
                room?.name ?? 'Panorama 360°',
                style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              const Text(
                'Mode immersif plein écran – gyroscope & hotspots\n(placeholder – module feat/virtual-tour)',
                style: TextStyle(color: Colors.white70),
                textAlign: TextAlign.center,
              ),
              if (room != null) ...[
                const SizedBox(height: 24),
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(room.panoramaUrl, height: 200, fit: BoxFit.cover),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
