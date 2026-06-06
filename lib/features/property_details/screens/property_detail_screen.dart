import 'package:flutter/material.dart';
import '../../../models/property.dart';
import '../../../shared/interfaces.dart';
import '../widgets/hero_header.dart';
import '../widgets/tab_selector.dart';
import '../widgets/tab_tour_360.dart';
import '../widgets/tab_rooms.dart';
import '../widgets/tab_info.dart';

class PropertyDetailScreen extends StatefulWidget {
  final Property property;
  final NavigationInterface? navigationInterface;
  final StateManagerInterface? stateManagerInterface;

  const PropertyDetailScreen({
    super.key,
    required this.property,
    this.navigationInterface,
    this.stateManagerInterface,
  });

  @override
  State<PropertyDetailScreen> createState() => _PropertyDetailScreenState();
}

class _PropertyDetailScreenState extends State<PropertyDetailScreen> {
  int _activeTabIndex = 2; // Default to "Informations" tab
  final List<String> _tabs = ['Visite 360°', 'Pièces', 'Informations'];
  
  // Track currently selected room for 360 preview/tour
  late Room _selectedRoom;

  @override
  void initState() {
    super.initState();
    _selectedRoom = widget.property.rooms.first;
  }

  void _handleRoomSelection(Room room, bool shouldSwitchTab) {
    setState(() {
      _selectedRoom = room;
      if (shouldSwitchTab) {
        _activeTabIndex = 0; // Switch to "Visite 360°" tab
      }
    });
    
    // Save current room to state manager if provided
    widget.stateManagerInterface?.setCurrentRoom(room.id);
  }

  void _handleStartVR(Room room) {
    if (widget.navigationInterface != null) {
      widget.navigationInterface!.goToVirtualTour(room.id);
    } else {
      // Fallback/Mock behavior if interface is not yet bound
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Lancement de la visite VR 360° pour : ${room.name}'),
          backgroundColor: const Color(0xFF0D9488),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero Image Header
            HeroHeader(
              property: widget.property,
              onBackPressed: () {
                if (widget.navigationInterface != null) {
                  widget.navigationInterface!.goToDashboard();
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Retour au Dashboard (NavigationInterface.goToDashboard)'),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                }
              },
            ),
            
            // Tab Selector (Blue/Grey palette)
            TabSelector(
              activeIndex: _activeTabIndex,
              tabs: _tabs,
              onTabSelected: (index) {
                setState(() {
                  _activeTabIndex = index;
                });
              },
            ),
            
            const SizedBox(height: 8),
            
            // Animated Switcher for smooth tab transitions
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: _buildTabContent(),
            ),
            
            // Padding bottom for scroll comfort
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildTabContent() {
    switch (_activeTabIndex) {
      case 0:
        return TabTour360(
          key: const ValueKey('tab-360'),
          property: widget.property,
          onStartTour: _handleStartVR,
        );
      case 1:
        return TabRooms(
          key: const ValueKey('tab-rooms'),
          property: widget.property,
          onRoomTap: (room) => _handleRoomSelection(room, true),
        );
      case 2:
      default:
        return TabInfo(
          key: const ValueKey('tab-info'),
          property: widget.property,
        );
    }
  }
}
