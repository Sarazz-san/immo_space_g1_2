import 'package:flutter/material.dart';

class FurnitureDetailScreen extends StatelessWidget {
  const FurnitureDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final furnitureName = ModalRoute.of(context)?.settings.arguments as String? ?? 'Mobilier 3D';
    
    return Scaffold(
      appBar: AppBar(
        title: Text(furnitureName),
        backgroundColor: const Color(0xFF0F4C81),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 250,
              width: double.infinity,
              color: Colors.grey[300],
              child: const Center(
                child: Text('[ Rendu 3D Rotatif - Modèle GLTF/GLB ]', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 16),
            Text(furnitureName, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const Text('Dimensions : H: 75cm | L: 120cm | P: 60cm', style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 8),
            const Text(
              'Ce modèle 3D de mobilier haut de gamme est optimisé pour un rendu en réalité augmentée à l\'échelle 1:1. '
              'Fabriqué avec des matériaux haut de gamme sélectionnés par nos partenaires designers.',
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pushNamed(context, '/ar-session', arguments: furnitureName);
                },
                icon: const Icon(Icons.camera, color: Colors.white),
                label: const Text('Placer en RA', style: TextStyle(color: Colors.white)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0D9488),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
