import 'package:equatable/equatable.dart';
import 'variant.dart';

class MenuItem extends Equatable {
  final String id;
  final String restaurantId;
  final String itemName;
  final String description;
  final double price;
  final String imageUrl;
  final bool isAvailable;
  final DateTime createdAt;
  final List<Variant> variants;

  const MenuItem({
    required this.id,
    required this.restaurantId,
    required this.itemName,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.isAvailable,
    required this.createdAt,
    this.variants = const [],
  });

  @override
  List<Object?> get props => [
    id,
    restaurantId,
    itemName,
    description,
    price,
    imageUrl,
    isAvailable,
    createdAt,
    variants,
  ];
}
