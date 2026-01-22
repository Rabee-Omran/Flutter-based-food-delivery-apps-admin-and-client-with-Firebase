import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/menu_item.dart';
import 'variant_model.dart';

class MenuItemModel extends MenuItem {
  const MenuItemModel({
    required super.id,
    required super.restaurantId,
    required super.itemName,
    required super.description,
    required super.price,
    required super.imageUrl,
    required super.isAvailable,
    required super.createdAt,
    super.variants,
  });

  factory MenuItemModel.fromJson(Map<String, dynamic> json, String id) {
    List<VariantModel> variantsList = [];
    if (json['variants'] != null && json['variants'] is List) {
      variantsList = (json['variants'] as List)
          .map((v) => VariantModel.fromJson(v as Map<String, dynamic>))
          .toList();
    }

    return MenuItemModel(
      id: id,
      restaurantId: json['restaurantId'] ?? '',
      itemName: json['itemName'] ?? '',
      description: json['description'] ?? '',
      price: (json['price'] ?? 0.0).toDouble(),
      imageUrl: json['imageUrl'] ?? '',
      isAvailable: json['availabilityStatus'] ?? true,
      createdAt: json['createdAt'] != null
          ? (json['createdAt'] as Timestamp).toDate()
          : DateTime.now(),
      variants: variantsList,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'restaurantId': restaurantId,
      'itemName': itemName,
      'description': description,
      'price': price,
      'imageUrl': imageUrl,
      'availabilityStatus': isAvailable,
      'createdAt': Timestamp.fromDate(createdAt),
      'variants': variants
          .map((v) => VariantModel.fromEntity(v).toJson())
          .toList(),
    };
  }

  factory MenuItemModel.fromEntity(MenuItem entity) {
    return MenuItemModel(
      id: entity.id,
      restaurantId: entity.restaurantId,
      itemName: entity.itemName,
      description: entity.description,
      price: entity.price,
      imageUrl: entity.imageUrl,
      isAvailable: entity.isAvailable,
      createdAt: entity.createdAt,
      variants: entity.variants.map((v) => VariantModel.fromEntity(v)).toList(),
    );
  }
}
