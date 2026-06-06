import 'package:flutter/material.dart';
import '../../../models/property.dart';

class TabTour360 extends StatefulWidget {
  final Property property;
  final Function(Room) onStartTour;

  const TabTour360({
    super.key,
    required this.property,
    required this.onStartTour,
  });

  @override
  State<TabTour360> createState() => _TabTour360State();
}

class _TabTour360State extends State<TabTour360> {
  late Room selectedRoom;

  @override
  void initState() {
    super.initState();
    selectedRoom = widget.property.rooms.first;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Title
          const Text(
            'Banc d\'essai virtuel 360°',
            style: TextStyle(
              color: Color(0xFF0F172A), // Slate 900
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Sélectionnez une pièce pour prévisualiser et lancer l\'immersion VR.',
            style: TextStyle(
              color: Color(0xFF64748B), // Slate 500
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 16),

          // Horizontal Room Chips Selector
          SizedBox(
            height: 40,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: widget.property.rooms.length,
              itemBuilder: (context, index) {
                final room = widget.property.rooms[index];
                final isSelected = room.id == selectedRoom.id;
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: ChoiceChip(
                    label: Text(room.name),
                    selected: isSelected,
                    selectedColor: const Color(0xFF0F4C81),
                    backgroundColor: const Color(0xFFF1F5F9),
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : const Color(0xFF334155),
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    onSelected: (selected) {
                      if (selected) {
                        setState(() {
                          selectedRoom = room;
                        });
                      }
                    },
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),

          // Immersive 360° Card Preview
          Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            clipBehavior: Clip.antiAlias,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Room Preview Image
                Image.network(
                  selectedRoom.imageUrl,
                  height: 220,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                
                // Darkened Overlay
                Container(
                  height: 220,
                  color: Colors.black.withOpacity(0.35),
                ),
                
                // Gyroscope & 360° Icon Overlay
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: const Icon(
                        Icons.cameraswitch, // Represents 360/panoramic view
                        color: Colors.white,
                        size: 40,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      selectedRoom.name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        shadows: [
                          Shadow(offset: Offset(0, 1), blurRadius: 4, color: Colors.black87),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Call To Action Button (Turquoise high visibility)
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => widget.onStartTour(selectedRoom),
              icon: const Icon(Icons.vrpano, color: Colors.white),
              label: const Text(
                'Lancer l\'immersion VR 360°',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                  color: Colors.white,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0D9488), // Turquoise Accent
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 3,
              ),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
