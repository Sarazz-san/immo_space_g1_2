import '../../../shared/interfaces.dart';

class MockNavigation implements NavigationInterface {
  @override
  void goToDashboard() {
    print('Navigation Mock: Redirection vers le Dashboard');
  }

  @override
  void goToVirtualTour(String roomId) {
    print('Navigation Mock: Lancement de la visite 360° pour la pièce $roomId');
  }

  @override
  void goToARPlacement(String furnitureId) {
    print('Navigation Mock: Lancement de la RA pour le meuble $furnitureId');
  }

  @override
  void openDrawer() {
    print('Navigation Mock: Ouverture du tiroir de navigation');
  }
}

class MockStateManager implements StateManagerInterface {
  FurnitureItem? _selectedFurniture;
  String? _currentRoomId;

  @override
  void setSelectedFurniture(FurnitureItem item) {
    _selectedFurniture = item;
    print('StateManager Mock: Meuble sélectionné mis à jour -> ${item.name}');
  }

  @override
  FurnitureItem? getSelectedFurniture() {
    return _selectedFurniture;
  }

  @override
  void setCurrentRoom(String roomId) {
    _currentRoomId = roomId;
    print('StateManager Mock: Pièce active mise à jour -> $roomId');
  }

  @override
  String? getCurrentRoom() {
    return _currentRoomId;
  }
}
