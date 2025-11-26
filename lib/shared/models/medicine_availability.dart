import 'package:equatable/equatable.dart';

class MedicineAvailability extends Equatable {
  final String id;
  final String medicineId;
  final String pharmacyId;
  final int stock;
  final double price;
  final DateTime lastUpdated;

  const MedicineAvailability({
    required this.id,
    required this.medicineId,
    required this.pharmacyId,
    required this.stock,
    required this.price,
    required this.lastUpdated,
  });

  bool get isAvailable => stock > 0;

  @override
  List<Object?> get props => [
    id,
    medicineId,
    pharmacyId,
    stock,
    price,
    lastUpdated,
  ];

  Map<String, dynamic> toJson() => {
    'id': id,
    'medicineId': medicineId,
    'pharmacyId': pharmacyId,
    'stock': stock,
    'price': price,
    'lastUpdated': lastUpdated.toIso8601String(),
  };

  factory MedicineAvailability.fromJson(Map<String, dynamic> json) =>
      MedicineAvailability(
        id: json['id'] as String,
        medicineId: json['medicineId'] as String,
        pharmacyId: json['pharmacyId'] as String,
        stock: json['stock'] as int,
        price: (json['price'] as num).toDouble(),
        lastUpdated: DateTime.parse(json['lastUpdated'] as String),
      );
}
