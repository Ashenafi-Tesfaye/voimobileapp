import 'package:flutter/material.dart';
import '../models/vehicle.dart';
import '../services/api_service.dart';

class VehicleProvider with ChangeNotifier {
  List<Vehicle> _vehicles = [];
  List<String> _makes = [];
  List<String> _reasons = [];
  List<String> _years = [];

  bool _isLoading = false;
  String? _errorMessage;

  // Filtered data
  String? _selectedMake;
  String? _selectedReason;
  String? _selectedYear;
  String _searchQuery = '';

  // Getters
  List<Vehicle> get vehicles => _getFilteredVehicles();
  List<Vehicle> get allVehicles => _vehicles;
  List<String> get makes => _makes;
  List<String> get reasons => _reasons;
  List<String> get years => _years;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String? get selectedMake => _selectedMake;
  String? get selectedReason => _selectedReason;
  String? get selectedYear => _selectedYear;
  String get searchQuery => _searchQuery;

  List<Vehicle> _getFilteredVehicles() {
    List<Vehicle> filtered = _vehicles;

    // Filter by make
    if (_selectedMake != null && _selectedMake!.isNotEmpty) {
      filtered = filtered
          .where(
            (vehicle) =>
                vehicle.make.toLowerCase() == _selectedMake!.toLowerCase(),
          )
          .toList();
    }

    // Filter by reason
    if (_selectedReason != null && _selectedReason!.isNotEmpty) {
      filtered = filtered
          .where(
            (vehicle) =>
                vehicle.reason.toLowerCase() == _selectedReason!.toLowerCase(),
          )
          .toList();
    }

    // Filter by year
    if (_selectedYear != null && _selectedYear!.isNotEmpty) {
      filtered = filtered
          .where((vehicle) => vehicle.vehicleYear == _selectedYear)
          .toList();
    }

    // Filter by search query
    if (_searchQuery.isNotEmpty) {
      filtered = filtered
          .where(
            (vehicle) =>
                vehicle.licensePlate.toLowerCase().contains(
                  _searchQuery.toLowerCase(),
                ) ||
                vehicle.ownersName.toLowerCase().contains(
                  _searchQuery.toLowerCase(),
                ) ||
                vehicle.model.toLowerCase().contains(
                  _searchQuery.toLowerCase(),
                ) ||
                vehicle.color.toLowerCase().contains(
                  _searchQuery.toLowerCase(),
                ),
          )
          .toList();
    }

    return filtered;
  }

  // Load all data
  Future<void> loadAllData() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await Future.wait([
        loadVehicles(),
        loadMakes(),
        loadReasons(),
        loadYears(),
      ]);
    } catch (e) {
      _errorMessage = 'Failed to load data: $e';
    }

    _isLoading = false;
    notifyListeners();
  }

  // Load vehicles
  Future<void> loadVehicles() async {
    try {
      _vehicles = await ApiService.getVehicles();
    } catch (e) {
      _errorMessage = 'Failed to load vehicles: $e';
      rethrow;
    }
  }

  // Load makes
  Future<void> loadMakes() async {
    try {
      _makes = await ApiService.getMakes();
    } catch (e) {
      _errorMessage = 'Failed to load makes: $e';
      rethrow;
    }
  }

  // Load reasons
  Future<void> loadReasons() async {
    try {
      _reasons = await ApiService.getReasons();
    } catch (e) {
      _errorMessage = 'Failed to load reasons: $e';
      rethrow;
    }
  }

  // Load years
  Future<void> loadYears() async {
    try {
      _years = await ApiService.getYears();
    } catch (e) {
      _errorMessage = 'Failed to load years: $e';
      rethrow;
    }
  }

  // Filter methods
  void setMakeFilter(String? make) {
    _selectedMake = make;
    notifyListeners();
  }

  void setReasonFilter(String? reason) {
    _selectedReason = reason;
    notifyListeners();
  }

  void setYearFilter(String? year) {
    _selectedYear = year;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void clearFilters() {
    _selectedMake = null;
    _selectedReason = null;
    _selectedYear = null;
    _searchQuery = '';
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
