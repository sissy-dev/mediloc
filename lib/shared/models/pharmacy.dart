import 'package:equatable/equatable.dart';

class Pharmacy extends Equatable {
  final String id;
  final String name;
  final String address;
  final double latitude;
  final double longitude;
  final String phone;
  final bool isOnDuty;
  final Map<String, dynamic>? openingHours;

  const Pharmacy({
    required this.id,
    required this.name,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.phone,
    this.isOnDuty = false,
    this.openingHours,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    address,
    latitude,
    longitude,
    phone,
    isOnDuty,
    openingHours,
  ];

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'address': address,
    'latitude': latitude,
    'longitude': longitude,
    'phone': phone,
    'isOnDuty': isOnDuty,
    'openingHours': openingHours,
  };

  factory Pharmacy.fromJson(Map<String, dynamic> json) => Pharmacy(
    id: json['id'] as String,
    name: json['name'] as String,
    address: json['address'] as String,
    latitude: (json['latitude'] as num).toDouble(),
    longitude: (json['longitude'] as num).toDouble(),
    phone: json['phone'] as String,
    isOnDuty: json['isOnDuty'] as bool? ?? false,
    openingHours: json['openingHours'] as Map<String, dynamic>?,
  );
}
