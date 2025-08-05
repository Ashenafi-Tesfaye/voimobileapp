import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/vehicle_provider.dart';
import '../theme.dart';
import '../models/vehicle.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    // Load vehicles when dashboard opens
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<VehicleProvider>(context, listen: false).loadVehicles();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('VOI Dashboard'),
        backgroundColor: AppTheme.navy,
        foregroundColor: Colors.white,
      ),
      body: Consumer<VehicleProvider>(
        builder: (context, vehicleProvider, child) {
          final vehicles = vehicleProvider.vehicles;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Statistics Cards
                _buildStatsGrid(vehicles),

                const SizedBox(height: 24),

                // Recent Updates Section
                const Text(
                  'Recent Updates',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.navy,
                  ),
                ),
                const SizedBox(height: 12),

                // Recent Updates Table
                _buildRecentUpdatesCard(vehicles),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildStatsGrid(List<Vehicle> vehicles) {
    final stats = _calculateStats(vehicles);

    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 1.5,
      children: [
        _buildStatCard('Total Vehicles', stats['total']!, Colors.blue),
        _buildStatCard('Silver Alerts', stats['silver']!, AppTheme.badgeSilver),
        _buildStatCard('Amber Alerts', stats['amber']!, AppTheme.badgeAmber),
        _buildStatCard('Stolen', stats['stolen']!, AppTheme.badgeStolen),
        _buildStatCard('Warrants', stats['warrant']!, AppTheme.badgeWarrant),
        _buildStatCard('Other', stats['other']!, AppTheme.mediumGray),
      ],
    );
  }

  Widget _buildStatCard(String label, int value, Color color) {
    return Card(
      elevation: 2,
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: () {
          // Navigate to filtered vehicles screen
          Navigator.pushNamed(context, '/vehicles', arguments: label);
        },
        child: Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                value.toString(),
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: const TextStyle(fontSize: 14, color: Colors.black54),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRecentUpdatesCard(List<Vehicle> vehicles) {
    // Sort vehicles by updated date and take the most recent 5
    final recentVehicles = List<Vehicle>.from(vehicles)
      ..sort((a, b) => b.updatedDate.compareTo(a.updatedDate))
      ..take(5).toList();

    return Card(
      elevation: 2,
      child: Column(
        children: [
          // Table Header
          Container(
            padding: const EdgeInsets.all(12),
            decoration: const BoxDecoration(
              color: Color(0xFFFAFAFA),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(8),
                topRight: Radius.circular(8),
              ),
            ),
            child: const Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Text(
                    'Plate',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Text(
                    'Reason',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    'Updated',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                  ),
                ),
              ],
            ),
          ),

          // Table Rows
          if (recentVehicles.isEmpty)
            const Padding(
              padding: EdgeInsets.all(24),
              child: Text(
                'No vehicles found',
                style: TextStyle(color: Colors.grey),
              ),
            )
          else
            ...recentVehicles.map((vehicle) => _buildTableRow(vehicle)),
        ],
      ),
    );
  }

  Widget _buildTableRow(Vehicle vehicle) {
    return InkWell(
      onTap: () {
        // Navigate to vehicle details
        _showVehicleDetails(vehicle);
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(color: AppTheme.mediumGray, width: 1),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              flex: 2,
              child: Text(
                vehicle.licensePlate,
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
            ),
            Expanded(flex: 3, child: _buildReasonBadge(vehicle.reason)),
            Expanded(
              flex: 2,
              child: Text(
                _formatDate(vehicle.updatedDate),
                style: const TextStyle(fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReasonBadge(String reason) {
    final color = AppTheme.getReasonColor(reason);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        reason,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.w500,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Map<String, int> _calculateStats(List<Vehicle> vehicles) {
    final stats = {
      'total': vehicles.length,
      'silver': 0,
      'amber': 0,
      'stolen': 0,
      'warrant': 0,
      'other': 0,
    };

    for (final vehicle in vehicles) {
      switch (vehicle.reason.toLowerCase()) {
        case 'silver alert':
          stats['silver'] = stats['silver']! + 1;
          break;
        case 'amber alert':
          stats['amber'] = stats['amber']! + 1;
          break;
        case 'stolen':
          stats['stolen'] = stats['stolen']! + 1;
          break;
        case 'arrest warrant':
          stats['warrant'] = stats['warrant']! + 1;
          break;
        default:
          stats['other'] = stats['other']! + 1;
          break;
      }
    }

    return stats;
  }

  String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  void _showVehicleDetails(Vehicle vehicle) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.7,
        minChildSize: 0.5,
        maxChildSize: 0.9,
        builder: (context, scrollController) => Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
          child: Column(
            children: [
              // Handle
              Container(
                margin: const EdgeInsets.only(top: 8, bottom: 16),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),

              // Content
              Expanded(
                child: SingleChildScrollView(
                  controller: scrollController,
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        vehicle.licensePlate,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.navy,
                        ),
                      ),
                      const SizedBox(height: 8),
                      _buildReasonBadge(vehicle.reason),
                      const SizedBox(height: 20),

                      _buildDetailRow('Make', vehicle.make),
                      _buildDetailRow('Model', vehicle.model),
                      _buildDetailRow('Year', vehicle.vehicleYear),
                      _buildDetailRow('Color', vehicle.color),
                      _buildDetailRow('Owner', vehicle.ownersName),
                      _buildDetailRow('Phone', vehicle.ownersPhone),
                      _buildDetailRow(
                        'Updated',
                        _formatDate(vehicle.updatedDate),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            child: Text(
              '$label:',
              style: const TextStyle(
                fontWeight: FontWeight.w500,
                color: Colors.grey,
              ),
            ),
          ),
          Expanded(child: Text(value, style: const TextStyle(fontSize: 16))),
        ],
      ),
    );
  }
}
