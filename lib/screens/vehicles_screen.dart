import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/vehicle_provider.dart';
import '../theme.dart';
import '../widgets/vehicle_card.dart';
import '../widgets/vehicle_filters.dart';

class VehiclesScreen extends StatefulWidget {
  const VehiclesScreen({super.key});

  @override
  State<VehiclesScreen> createState() => _VehiclesScreenState();
}

class _VehiclesScreenState extends State<VehiclesScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<VehicleProvider>(
      builder: (context, vehicleProvider, child) {
        return Scaffold(
          body: Column(
            children: [
              // Search and filters
              Container(
                color: AppTheme.surface,
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    // Search bar
                    TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        hintText: 'Search by license plate, owner, model...',
                        prefixIcon: const Icon(Icons.search),
                        suffixIcon: _searchController.text.isNotEmpty
                            ? IconButton(
                                icon: const Icon(Icons.clear),
                                onPressed: () {
                                  _searchController.clear();
                                  vehicleProvider.setSearchQuery('');
                                },
                              )
                            : null,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onChanged: (value) {
                        vehicleProvider.setSearchQuery(value);
                      },
                    ),
                    const SizedBox(height: 12),

                    // Filters
                    const VehicleFilters(),
                  ],
                ),
              ),

              // Results header
              Container(
                color: AppTheme.background,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${vehicleProvider.vehicles.length} vehicles found',
                      style: const TextStyle(
                        fontWeight: FontWeight.w500,
                        color: AppTheme.textColor,
                      ),
                    ),
                    if (vehicleProvider.vehicles.length !=
                        vehicleProvider.allVehicles.length)
                      TextButton(
                        onPressed: () {
                          vehicleProvider.clearFilters();
                          _searchController.clear();
                        },
                        child: const Text('Clear filters'),
                      ),
                  ],
                ),
              ),

              // Vehicle list
              Expanded(
                child: RefreshIndicator(
                  onRefresh: () => vehicleProvider.loadAllData(),
                  child: _buildVehicleList(vehicleProvider),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildVehicleList(VehicleProvider vehicleProvider) {
    if (vehicleProvider.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (vehicleProvider.errorMessage != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 64, color: Colors.red[300]),
            const SizedBox(height: 16),
            Text(
              'Error loading vehicles',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: Colors.red[700],
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Text(
                vehicleProvider.errorMessage!,
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.red[600]),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => vehicleProvider.loadAllData(),
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (vehicleProvider.vehicles.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off, size: 64, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text(
              vehicleProvider.allVehicles.isEmpty
                  ? 'No vehicles found'
                  : 'No vehicles match your filters',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: Colors.grey[600],
              ),
            ),
            if (vehicleProvider.allVehicles.isNotEmpty) ...[
              const SizedBox(height: 8),
              const Text(
                'Try adjusting your search or filters',
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 16),
      itemCount: vehicleProvider.vehicles.length,
      itemBuilder: (context, index) {
        final vehicle = vehicleProvider.vehicles[index];
        return VehicleCard(vehicle: vehicle);
      },
    );
  }
}
