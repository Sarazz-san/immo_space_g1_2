/// CONTRAT entre modules – NE PAS MODIFIER sans validation du groupe
/// ImmoSpace – 6 modules

// ===== CATALOG =====
abstract class CatalogInterface {
  List<FurnitureItem> getFurnitureList();
  FurnitureDetail getFurnitureDetail(String id);
}

class FurnitureItem {
  final String id;
  final String name;
  final String category;
  final String thumbnailUrl;
  FurnitureItem({required this.id, required this.name, required this.category, required this.thumbnailUrl});
}

class FurnitureDetail {
  final String id;
  final String name;
  final String description;
  final String modelUrl; // .glb ou .gltf
  FurnitureDetail({required this.id, required this.name, required this.description, required this.modelUrl});
}

// ===== VIRTUAL TOUR =====
abstract class VirtualTourInterface {
  void loadPanorama(String roomId);
  void onGyroscopeUpdate(); // appelé par les capteurs
  void addHotspot(String roomId, double theta, double phi, String targetRoomId);
}

// ===== AR FURNITURE =====
abstract class ARFurnitureInterface {
  Future<bool> startARSession();
  void placeFurniture(String modelUrl);
  void rotateFurniture(double angle);
  void translateFurniture(double dx, double dy);
  void stopARSession();
}

// ===== NAVIGATION =====
abstract class NavigationInterface {
  void goToDashboard();
  void goToVirtualTour(String roomId);
  void goToARPlacement(String furnitureId);
  void openDrawer();
}

// ===== STATE MANAGER =====
abstract class StateManagerInterface {
  // Gère l'état global (Provider / Bloc)
  void setSelectedFurniture(FurnitureItem item);
  FurnitureItem? getSelectedFurniture();
  void setCurrentRoom(String roomId);
  String? getCurrentRoom();
}
