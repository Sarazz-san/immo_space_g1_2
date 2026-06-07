class Room {
  final String id;
  final String name;
  final String imageUrl;
  final String panoramaUrl;
  final String description;

  const Room({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.panoramaUrl,
    required this.description,
  });
}

class Property {
  final String id;
  final String title;
  final String description;
  final double price;
  final double surface; // in m²
  final int bedrooms;
  final int bathrooms;
  final int roomsCount;
  final String imageUrl;
  final String location;
  final List<Room> rooms;
  final List<String> features;
  final String type; // 'Maison', 'Appartement', 'Loft'

  const Property({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.surface,
    required this.bedrooms,
    required this.bathrooms,
    required this.roomsCount,
    required this.imageUrl,
    required this.location,
    required this.rooms,
    required this.features,
    required this.type,
  });
}
