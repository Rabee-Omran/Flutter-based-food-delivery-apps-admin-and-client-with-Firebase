import 'package:equatable/equatable.dart';

class Restaurant extends Equatable {
  final String id;
  final String name;
  final String address;
  final String phone;
  final double rating;
  final int reviewCount;
  final String cuisineType;
  final String imageUrl;
  final DateTime createdAt;

  const Restaurant({
    required this.id,
    required this.name,
    required this.address,
    required this.phone,
    required this.rating,
    this.reviewCount = 0,
    required this.cuisineType,
    required this.imageUrl,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    address,
    phone,
    rating,
    reviewCount,
    cuisineType,
    imageUrl,
    createdAt,
  ];
}
