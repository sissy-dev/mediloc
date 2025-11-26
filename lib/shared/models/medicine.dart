import 'package:equatable/equatable.dart';

class Medicine extends Equatable {
  final String id;
  final String name;
  final String? molecule;
  final String? category;
  final String? description;

  const Medicine({
    required this.id,
    required this.name,
    this.molecule,
    this.category,
    this.description,
  });

  @override
  List<Object?> get props => [id, name, molecule, category, description];

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'molecule': molecule,
    'category': category,
    'description': description,
  };

  factory Medicine.fromJson(Map<String, dynamic> json) => Medicine(
    id: json['id'] as String,
    name: json['name'] as String,
    molecule: json['molecule'] as String?,
    category: json['category'] as String?,
    description: json['description'] as String?,
  );
}
