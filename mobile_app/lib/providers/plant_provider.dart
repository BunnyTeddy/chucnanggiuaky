import 'package:flutter/material.dart';
import '../models/plant_model.dart';
// import '../services/api/plant_api_service.dart'; // COMMENTED OUT - USING MOCK DATA

class PlantProvider with ChangeNotifier {
  // final PlantApiService _plantApiService = PlantApiService(); // COMMENTED OUT

  List<PlantModel> _plants = [];
  PlantModel? _selectedPlant;
  bool _isLoading = false;
  String? _error;

  List<PlantModel> get plants => _plants;
  PlantModel? get selectedPlant => _selectedPlant;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // 🎨 DEV MODE: Load mock data for testing without Firebase
  void loadMockData() {
    _plants = [
      PlantModel(
        id: 'mock-plant-001',
        userId: 'mock-user',
        name: '🌵 Sen Đá',
        species: 'Succulent',
        description: 'Cây sen đá dễ trồng, chịu hạn tốt',
        plantedDate: DateTime.now().subtract(const Duration(days: 30)),
        imageUrl:
            'https://images.unsplash.com/photo-1459156212016-c812468e2115?w=500',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
      PlantModel(
        id: 'mock-plant-002',
        userId: 'mock-user',
        name: '🌿 Trầu Bà',
        species: 'Pothos',
        description: 'Cây trầu bà lá xanh mát, dễ chăm sóc',
        plantedDate: DateTime.now().subtract(const Duration(days: 45)),
        imageUrl:
            'https://images.unsplash.com/photo-1463320726281-696a485928c7?w=500',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
      PlantModel(
        id: 'mock-plant-003',
        userId: 'mock-user',
        name: '🌸 Hoa Hồng',
        species: 'Rose',
        description: 'Hoa hồng đỏ thắm, hương thơm ngát',
        plantedDate: DateTime.now().subtract(const Duration(days: 60)),
        imageUrl:
            'https://images.unsplash.com/photo-1518709594023-6eab9bab7b23?w=500',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
    ];
    notifyListeners();
  }

  // Load plants for a user (MOCK VERSION - NO FIREBASE)
  Future<void> loadPlants(String userId) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      // Simulate network delay
      await Future.delayed(const Duration(milliseconds: 500));

      // Load mock data instead of Firebase
      loadMockData();

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Add new plant (MOCK VERSION - NO FIREBASE)
  Future<bool> addPlant(PlantModel plant) async {
    try {
      _isLoading = true;
      notifyListeners();

      // Simulate network delay
      await Future.delayed(const Duration(milliseconds: 500));

      // Generate mock ID
      final plantId = 'mock-plant-${DateTime.now().millisecondsSinceEpoch}';

      // Create new plant with ID
      final newPlantWithId = PlantModel(
        id: plantId,
        userId: plant.userId,
        name: plant.name,
        species: plant.species,
        description: plant.description,
        imageUrl: plant.imageUrl,
        plantedDate: plant.plantedDate,
        createdAt: DateTime.now(), 
        updatedAt: DateTime.now(),
      );

      // Add to local list
      _plants.add(newPlantWithId);

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Update plant (MOCK VERSION - NO FIREBASE)
  Future<bool> updatePlant(String plantId, PlantModel plant) async {
    try {
      _isLoading = true;
      notifyListeners();

      // Simulate network delay
      await Future.delayed(const Duration(milliseconds: 500));

      var index = _plants.indexWhere((p) => p.id == plantId);
      if (index != -1) {
        _plants[index] = plant;
      }

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Delete plant (MOCK VERSION - NO FIREBASE)
  Future<bool> deletePlant(String plantId) async {
    try {
      if (plantId.isEmpty) {
        return false;
      }

      _isLoading = true;
      notifyListeners();

      // Simulate network delay
      await Future.delayed(const Duration(milliseconds: 500));

      _plants.removeWhere((p) => p.id == plantId);

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Select a plant
  void selectPlant(PlantModel plant) {
    _selectedPlant = plant;
    notifyListeners();
  }

  // Search plants (MOCK VERSION - NO FIREBASE)
  Future<List<PlantModel>> searchPlants(String userId, String query) async {
    try {
      // Simple local search
      final lowerQuery = query.toLowerCase();
      return _plants.where((plant) =>
        plant.name.toLowerCase().contains(lowerQuery) ||
        plant.species.toLowerCase().contains(lowerQuery)
      ).toList();
    } catch (e) {
      _error = e.toString();
      return [];
    }
  }

  // Clear error
  void clearError() {
    _error = null;
    notifyListeners();
  }
}