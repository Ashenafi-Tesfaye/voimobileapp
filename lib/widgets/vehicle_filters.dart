import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/vehicle_provider.dart';
import '../theme.dart';

class VehicleFilters extends StatelessWidget {
  const VehicleFilters({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<VehicleProvider>(
      builder: (context, vehicleProvider, child) {
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              // Make filter
              _FilterChip(
                label: 'Make',
                value: vehicleProvider.selectedMake,
                options: vehicleProvider.makes,
                onChanged: vehicleProvider.setMakeFilter,
              ),
              const SizedBox(width: 8),

              // Reason filter
              _FilterChip(
                label: 'Reason',
                value: vehicleProvider.selectedReason,
                options: vehicleProvider.reasons,
                onChanged: vehicleProvider.setReasonFilter,
              ),
              const SizedBox(width: 8),

              // Year filter
              _FilterChip(
                label: 'Year',
                value: vehicleProvider.selectedYear,
                options: vehicleProvider.years,
                onChanged: vehicleProvider.setYearFilter,
              ),
              const SizedBox(width: 8),

              // Clear filters button
              if (vehicleProvider.selectedMake != null ||
                  vehicleProvider.selectedReason != null ||
                  vehicleProvider.selectedYear != null ||
                  vehicleProvider.searchQuery.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: TextButton.icon(
                    onPressed: vehicleProvider.clearFilters,
                    icon: const Icon(Icons.clear_all, size: 18),
                    label: const Text('Clear'),
                    style: TextButton.styleFrom(
                      foregroundColor: AppTheme.navy,
                      textStyle: const TextStyle(fontSize: 14),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final String? value;
  final List<String> options;
  final ValueChanged<String?> onChanged;

  const _FilterChip({
    required this.label,
    required this.value,
    required this.options,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => _showFilterDialog(context),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: value != null ? AppTheme.navy : AppTheme.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: value != null ? AppTheme.navy : AppTheme.mediumGray,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              value ?? label,
              style: TextStyle(
                color: value != null ? Colors.white : AppTheme.textColor,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(width: 4),
            Icon(
              Icons.arrow_drop_down,
              size: 18,
              color: value != null ? Colors.white : AppTheme.textColor,
            ),
          ],
        ),
      ),
    );
  }

  void _showFilterDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        ),
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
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

              // Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Text(
                      'Filter by $label',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.navy,
                      ),
                    ),
                    const Spacer(),
                    if (value != null)
                      TextButton(
                        onPressed: () {
                          onChanged(null);
                          Navigator.of(context).pop();
                        },
                        child: const Text('Clear'),
                      ),
                  ],
                ),
              ),

              // Options
              Flexible(
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    // All option
                    ListTile(
                      leading: Radio<String?>(
                        value: null,
                        groupValue: value,
                        onChanged: (newValue) {
                          onChanged(newValue);
                          Navigator.of(context).pop();
                        },
                        activeColor: AppTheme.navy,
                      ),
                      title: Text('All ${label}s'),
                      onTap: () {
                        onChanged(null);
                        Navigator.of(context).pop();
                      },
                    ),

                    // Specific options
                    ...options.map(
                      (option) => ListTile(
                        leading: Radio<String?>(
                          value: option,
                          groupValue: value,
                          onChanged: (newValue) {
                            onChanged(newValue);
                            Navigator.of(context).pop();
                          },
                          activeColor: AppTheme.navy,
                        ),
                        title: Text(option),
                        trailing: label == 'Reason'
                            ? Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: AppTheme.getReasonColor(option),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  option,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              )
                            : null,
                        onTap: () {
                          onChanged(option);
                          Navigator.of(context).pop();
                        },
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
