class Vehicle {
  final String licensePlate;
  final String reason;
  final String make;
  final String model;
  final String vehicleYear;
  final String color;
  final String ownersName;
  final String ownersPhone;
  final DateTime updatedDate;

  Vehicle({
    required this.licensePlate,
    required this.reason,
    required this.make,
    required this.model,
    required this.vehicleYear,
    required this.color,
    required this.ownersName,
    required this.ownersPhone,
    required this.updatedDate,
  });

  factory Vehicle.fromJson(Map<String, dynamic> json) {
    return Vehicle(
      licensePlate: json['licensePlate'] ?? '',
      reason: json['reason'] ?? '',
      make: json['make'] ?? '',
      model: json['model'] ?? '',
      vehicleYear: json['vehicleYear'] ?? '',
      color: json['color'] ?? '',
      ownersName: json['ownersName'] ?? '',
      ownersPhone: json['ownersPhone'] ?? '',
      updatedDate: DateTime.parse(
        json['updatedDate'] ?? DateTime.now().toIso8601String(),
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'licensePlate': licensePlate,
      'reason': reason,
      'make': make,
      'model': model,
      'vehicleYear': vehicleYear,
      'color': color,
      'ownersName': ownersName,
      'ownersPhone': ownersPhone,
      'updatedDate': updatedDate.toIso8601String(),
    };
  }
}
