import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/vehicle_provider.dart';
import '../theme.dart';

class ReasonsScreen extends StatelessWidget {
  const ReasonsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<VehicleProvider>(
      builder: (context, vehicleProvider, child) {
        return Scaffold(
          body: RefreshIndicator(
            onRefresh: () => vehicleProvider.loadAllData(),
            child: _buildContent(vehicleProvider),
          ),
        );
      },
    );
  }

  Widget _buildContent(VehicleProvider vehicleProvider) {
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
              'Error loading data',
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

    final reasonStats = _calculateReasonStats(vehicleProvider.allVehicles);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Header
        const Text(
          'Alert Reasons',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: AppTheme.navy,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Overview of all alert types in the system',
          style: TextStyle(
            fontSize: 16,
            color: AppTheme.textColor.withOpacity(0.7),
          ),
        ),
        const SizedBox(height: 24),

        // Statistics cards
        ...reasonStats.entries.map(
          (entry) => _ReasonCard(
            reason: entry.key,
            count: entry.value,
            total: vehicleProvider.allVehicles.length,
            onTap: () => _filterByReason(vehicleProvider, entry.key),
          ),
        ),

        if (reasonStats.isEmpty) ...[
          const SizedBox(height: 100),
          Center(
            child: Column(
              children: [
                Icon(Icons.warning_amber, size: 64, color: Colors.grey[400]),
                const SizedBox(height: 16),
                Text(
                  'No alert reasons found',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Map<String, int> _calculateReasonStats(List vehicles) {
    final stats = <String, int>{};
    for (final vehicle in vehicles) {
      final reason = vehicle.reason;
      stats[reason] = (stats[reason] ?? 0) + 1;
    }
    return Map.fromEntries(
      stats.entries.toList()..sort((a, b) => b.value.compareTo(a.value)),
    );
  }

  void _filterByReason(VehicleProvider vehicleProvider, String reason) {
    vehicleProvider.setReasonFilter(reason);
    // Note: In a real app with proper navigation, you'd navigate to the vehicles tab
    // For now, we'll just set the filter and the user can switch to the vehicles tab
  }
}

class _ReasonCard extends StatelessWidget {
  final String reason;
  final int count;
  final int total;
  final VoidCallback onTap;

  const _ReasonCard({
    required this.reason,
    required this.count,
    required this.total,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final percentage = total > 0 ? (count / total * 100) : 0.0;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  // Reason badge
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.getReasonColor(reason),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      reason,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  const Spacer(),
                  // Count
                  Text(
                    '$count vehicles',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.navy,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Progress bar
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 8,
                      decoration: BoxDecoration(
                        color: AppTheme.mediumGray,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: FractionallySizedBox(
                        alignment: Alignment.centerLeft,
                        widthFactor: percentage / 100,
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppTheme.getReasonColor(reason),
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    '${percentage.toStringAsFixed(1)}%',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: AppTheme.textColor.withOpacity(0.7),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // Description
              Text(
                _getReasonDescription(reason),
                style: TextStyle(
                  fontSize: 14,
                  color: AppTheme.textColor.withOpacity(0.7),
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getReasonDescription(String reason) {
    switch (reason.toLowerCase()) {
      case 'amber alert':
        return 'Emergency alert for child abduction cases requiring immediate public assistance.';
      case 'silver alert':
        return 'Alert for missing seniors or adults with cognitive impairments.';
      case 'stolen':
        return 'Vehicles reported as stolen and should be recovered.';
      case 'arrest warrant':
        return 'Vehicles associated with individuals who have outstanding arrest warrants.';
      default:
        return 'Vehicle flagged for law enforcement attention.';
    }
  }
}
