import 'package:flutter/material.dart';

import '../../mocks/mock_data.dart';
import '../../models/property.dart';
import '../integration/app_theme.dart';

enum _FilterType { prix, localisation, type }

class PropertyListScreen extends StatefulWidget {
  const PropertyListScreen({super.key});

  @override
  State<PropertyListScreen> createState() => _PropertyListScreenState();
}

class _PropertyListScreenState extends State<PropertyListScreen> {
  _FilterType _activeFilter = _FilterType.prix;
  String? _selectedChip;
  final List<Property> _displayed = [];
  final ScrollController _scrollController = ScrollController();
  bool _isLoading = false;
  int _page = 0;
  static const _pageSize = 2;

  static const _priceFilters = ['Tous', '< 700 k€', '700 k€ – 1 M€', '> 1 M€'];
  static const _locationFilters = ['Tous', 'Paris', 'Lyon', 'Bordeaux'];
  static const _typeFilters = ['Tous', 'Maison', 'Appartement', 'Loft'];

  @override
  void initState() {
    super.initState();
    _loadMore();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  List<String> get _currentChips {
    switch (_activeFilter) {
      case _FilterType.prix:
        return _priceFilters;
      case _FilterType.localisation:
        return _locationFilters;
      case _FilterType.type:
        return _typeFilters;
    }
  }

  List<Property> get _filteredSource {
    var list = List<Property>.from(mockProperties);

    if (_selectedChip != null && _selectedChip != 'Tous') {
      switch (_activeFilter) {
        case _FilterType.prix:
          if (_selectedChip == '< 700 k€') {
            list = list.where((p) => p.price < 700000).toList();
          } else if (_selectedChip == '700 k€ – 1 M€') {
            list = list.where((p) => p.price >= 700000 && p.price <= 1000000).toList();
          } else if (_selectedChip == '> 1 M€') {
            list = list.where((p) => p.price > 1000000).toList();
          }
        case _FilterType.localisation:
          list = list.where((p) => p.location == _selectedChip).toList();
        case _FilterType.type:
          list = list.where((p) => p.type == _selectedChip).toList();
      }
    }

    switch (_activeFilter) {
      case _FilterType.prix:
        list.sort((a, b) => a.price.compareTo(b.price));
      case _FilterType.localisation:
        list.sort((a, b) => a.location.compareTo(b.location));
      case _FilterType.type:
        list.sort((a, b) => a.type.compareTo(b.type));
    }

    return list;
  }

  void _resetAndLoad() {
    setState(() {
      _displayed.clear();
      _page = 0;
    });
    _loadMore();
  }

  Future<void> _loadMore() async {
    if (_isLoading) return;
    setState(() => _isLoading = true);

    await Future<void>.delayed(const Duration(milliseconds: 400));

    final source = _filteredSource;
    final start = _page * _pageSize;
    if (start < source.length) {
      final end = (start + _pageSize).clamp(0, source.length);
      setState(() {
        _displayed.addAll(source.sublist(start, end));
        _page++;
        _isLoading = false;
      });
    } else {
      setState(() => _isLoading = false);
    }
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 120) {
      _loadMore();
    }
  }

  String _formatPrice(double price) {
    if (price >= 1000000) {
      return '${(price / 1000000).toStringAsFixed(2)} M€';
    }
    return '${(price / 1000).toStringAsFixed(0)} k€';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Liste des biens',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textDark,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${_filteredSource.length} bien${_filteredSource.length > 1 ? 's' : ''} disponible${_filteredSource.length > 1 ? 's' : ''}',
                style: const TextStyle(color: AppTheme.textMuted, fontSize: 14),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              _FilterTab(
                label: 'Prix',
                selected: _activeFilter == _FilterType.prix,
                onTap: () {
                  setState(() {
                    _activeFilter = _FilterType.prix;
                    _selectedChip = null;
                  });
                  _resetAndLoad();
                },
              ),
              const SizedBox(width: 8),
              _FilterTab(
                label: 'Localisation',
                selected: _activeFilter == _FilterType.localisation,
                onTap: () {
                  setState(() {
                    _activeFilter = _FilterType.localisation;
                    _selectedChip = null;
                  });
                  _resetAndLoad();
                },
              ),
              const SizedBox(width: 8),
              _FilterTab(
                label: 'Type',
                selected: _activeFilter == _FilterType.type,
                onTap: () {
                  setState(() {
                    _activeFilter = _FilterType.type;
                    _selectedChip = null;
                  });
                  _resetAndLoad();
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 44,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: _currentChips.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final chip = _currentChips[index];
              final isSelected = _selectedChip == chip || (_selectedChip == null && chip == 'Tous');
              return FilterChip(
                label: Text(chip),
                selected: isSelected,
                onSelected: (_) {
                  setState(() => _selectedChip = chip);
                  _resetAndLoad();
                },
                selectedColor: AppTheme.primaryBlue,
                checkmarkColor: Colors.white,
                labelStyle: TextStyle(
                  color: isSelected ? Colors.white : AppTheme.textDark,
                  fontSize: 13,
                ),
                backgroundColor: Colors.white,
                side: BorderSide(
                  color: isSelected ? AppTheme.primaryBlue : const Color(0xFFE2E8F0),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: _displayed.isEmpty && !_isLoading
              ? const Center(child: Text('Aucun bien ne correspond aux filtres'))
              : ListView.separated(
                  controller: _scrollController,
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
                  itemCount: _displayed.length + (_isLoading ? 1 : 0),
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    if (index >= _displayed.length) {
                      return const Padding(
                        padding: EdgeInsets.all(16),
                        child: Center(child: CircularProgressIndicator()),
                      );
                    }
                    final property = _displayed[index];
                    return _PropertyListCard(
                      property: property,
                      formattedPrice: _formatPrice(property.price),
                      onTap: () => Navigator.pushNamed(
                        context,
                        '/property-detail',
                        arguments: property.id,
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}

class _FilterTab extends StatelessWidget {
  const _FilterTab({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? AppTheme.primaryBlue : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected ? AppTheme.primaryBlue : const Color(0xFFE2E8F0),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : AppTheme.textDark,
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}

class _PropertyListCard extends StatelessWidget {
  const _PropertyListCard({
    required this.property,
    required this.formattedPrice,
    required this.onTap,
  });

  final Property property;
  final String formattedPrice;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        child: Row(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.horizontal(left: Radius.circular(12)),
              child: Image.network(
                property.imageUrl,
                width: 120,
                height: 110,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => Container(
                  width: 120,
                  height: 110,
                  color: AppTheme.surfaceGrey,
                  child: const Icon(Icons.image_not_supported),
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
                      property.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: AppTheme.textDark,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      property.location,
                      style: const TextStyle(color: AppTheme.textMuted, fontSize: 12),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      formattedPrice,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: AppTheme.primaryBlue,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        _SmallMetric(icon: Icons.square_foot, text: '${property.surface.toInt()} m²'),
                        const SizedBox(width: 12),
                        _SmallMetric(icon: Icons.door_front_door_rounded, text: '${property.roomsCount} pièces'),
                        const SizedBox(width: 12),
                        _SmallMetric(icon: Icons.bed_rounded, text: '${property.bedrooms} ch.'),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SmallMetric extends StatelessWidget {
  const _SmallMetric({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: AppTheme.textMuted),
        const SizedBox(width: 2),
        Text(text, style: const TextStyle(fontSize: 11, color: AppTheme.textMuted)),
      ],
    );
  }
}
