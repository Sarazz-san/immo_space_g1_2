import 'package:flutter/material.dart';

import '../../mocks/mock_data.dart';
import '../../models/property.dart';
import '../integration/app_theme.dart';

enum _DetailTab { visite, pieces, informations }

class PropertyDetailScreen extends StatefulWidget {
  const PropertyDetailScreen({super.key, required this.propertyId});

  final String propertyId;

  @override
  State<PropertyDetailScreen> createState() => _PropertyDetailScreenState();
}

class _PropertyDetailScreenState extends State<PropertyDetailScreen> {
  _DetailTab _activeTab = _DetailTab.visite;

  Property? get _property {
    try {
      return mockProperties.firstWhere((p) => p.id == widget.propertyId);
    } catch (_) {
      return null;
    }
  }

  String _formatPrice(double price) {
    if (price >= 1000000) {
      return '${(price / 1000000).toStringAsFixed(2)} M€';
    }
    return '${(price / 1000).toStringAsFixed(0)} k€';
  }

  void _openVirtualTour(String roomId) {
    Navigator.pushNamed(
      context,
      '/virtual-tour',
      arguments: {'roomId': roomId, 'propertyId': widget.propertyId},
    );
  }

  @override
  Widget build(BuildContext context) {
    final property = _property;
    if (property == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Bien introuvable')),
        body: const Center(child: Text('Ce bien n\'existe pas.')),
      );
    }

    return Scaffold(
      backgroundColor: AppTheme.surfaceGrey,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 280,
            pinned: true,
            backgroundColor: AppTheme.primaryBlue,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    property.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => Container(color: AppTheme.surfaceGrey),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.5),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppTheme.accentTeal,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      property.type,
                      style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    property.title,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textDark,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.location_on, size: 16, color: AppTheme.textMuted),
                      const SizedBox(width: 4),
                      Text(property.location, style: const TextStyle(color: AppTheme.textMuted)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _formatPrice(property.price),
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primaryBlue,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      _InfoBadge(icon: Icons.square_foot, label: '${property.surface.toInt()} m²'),
                      const SizedBox(width: 8),
                      _InfoBadge(icon: Icons.bed_rounded, label: '${property.bedrooms} chambres'),
                      const SizedBox(width: 8),
                      _InfoBadge(icon: Icons.bathtub_outlined, label: '${property.bathrooms} SdB'),
                    ],
                  ),
                  const SizedBox(height: 24),
                  _TabBar(
                    activeTab: _activeTab,
                    onChanged: (tab) => setState(() => _activeTab = tab),
                  ),
                  const SizedBox(height: 16),
                  _TabContent(
                    activeTab: _activeTab,
                    property: property,
                    onRoomTap: _openVirtualTour,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TabBar extends StatelessWidget {
  const _TabBar({required this.activeTab, required this.onChanged});

  final _DetailTab activeTab;
  final ValueChanged<_DetailTab> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(4),
      child: Row(
        children: [
          _TabButton(
            label: 'Visite 360°',
            icon: Icons.threesixty,
            selected: activeTab == _DetailTab.visite,
            onTap: () => onChanged(_DetailTab.visite),
          ),
          _TabButton(
            label: 'Pièces',
            icon: Icons.meeting_room_outlined,
            selected: activeTab == _DetailTab.pieces,
            onTap: () => onChanged(_DetailTab.pieces),
          ),
          _TabButton(
            label: 'Informations',
            icon: Icons.info_outline,
            selected: activeTab == _DetailTab.informations,
            onTap: () => onChanged(_DetailTab.informations),
          ),
        ],
      ),
    );
  }
}

class _TabButton extends StatelessWidget {
  const _TabButton({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: selected ? AppTheme.primaryBlue : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            children: [
              Icon(icon, size: 18, color: selected ? Colors.white : AppTheme.textMuted),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: selected ? Colors.white : AppTheme.textMuted,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TabContent extends StatelessWidget {
  const _TabContent({
    required this.activeTab,
    required this.property,
    required this.onRoomTap,
  });

  final _DetailTab activeTab;
  final Property property;
  final void Function(String roomId) onRoomTap;

  @override
  Widget build(BuildContext context) {
    switch (activeTab) {
      case _DetailTab.visite:
        return _RoomList(
          property: property,
          subtitle: 'Sélectionnez une pièce pour lancer la visite immersive 360°',
          onRoomTap: onRoomTap,
        );
      case _DetailTab.pieces:
        return _RoomList(
          property: property,
          subtitle: 'Volumes et espaces de vie',
          onRoomTap: onRoomTap,
        );
      case _DetailTab.informations:
        return _InformationPanel(property: property);
    }
  }
}

class _RoomList extends StatelessWidget {
  const _RoomList({
    required this.property,
    required this.subtitle,
    required this.onRoomTap,
  });

  final Property property;
  final String subtitle;
  final void Function(String roomId) onRoomTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(subtitle, style: const TextStyle(color: AppTheme.textMuted, fontSize: 14)),
        const SizedBox(height: 12),
        for (final room in property.rooms)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Card(
              child: InkWell(
                onTap: () => onRoomTap(room.id),
                borderRadius: BorderRadius.circular(12),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.horizontal(left: Radius.circular(12)),
                      child: Image.network(
                        room.imageUrl,
                        width: 90,
                        height: 72,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => Container(
                          width: 90,
                          height: 72,
                          color: AppTheme.surfaceGrey,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              room.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: AppTheme.textDark,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              room.description,
                              style: const TextStyle(color: AppTheme.textMuted, fontSize: 12),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.only(right: 12),
                      child: Icon(Icons.arrow_forward_ios, size: 16, color: AppTheme.primaryBlue),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _InformationPanel extends StatelessWidget {
  const _InformationPanel({required this.property});

  final Property property;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Description',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppTheme.textDark),
        ),
        const SizedBox(height: 8),
        Text(property.description, style: const TextStyle(color: AppTheme.textDark, height: 1.5)),
        const SizedBox(height: 20),
        const Text(
          'Caractéristiques',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppTheme.textDark),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final feature in property.features)
              Chip(
                label: Text(feature),
                backgroundColor: Colors.white,
                side: const BorderSide(color: Color(0xFFE2E8F0)),
              ),
          ],
        ),
      ],
    );
  }
}

class _InfoBadge extends StatelessWidget {
  const _InfoBadge({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: AppTheme.primaryBlue),
          const SizedBox(width: 4),
          Text(label, style: const TextStyle(fontSize: 12, color: AppTheme.textDark)),
        ],
      ),
    );
  }
}
