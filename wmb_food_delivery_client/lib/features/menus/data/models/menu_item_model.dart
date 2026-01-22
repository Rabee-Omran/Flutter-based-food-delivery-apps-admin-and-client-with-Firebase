import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/menu_item_entity.dart';
import '../../domain/entities/variant.dart';

class MenuItemModel extends MenuItemEntity {
  const MenuItemModel({
    required super.id,
    required super.restaurantId,
    required super.itemName,
    required super.description,
    required super.price,
    required super.imageUrl,
    required super.isAvailable,
    super.variants,
  });

  factory MenuItemModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    List<Variant> variantsList = [];
    if (data['variants'] != null && data['variants'] is List) {
      variantsList = (data['variants'] as List).map((v) {
        final variantData = v as Map<String, dynamic>;
        final options =
            (variantData['options'] as List?)
                ?.map(
                  (opt) => VariantOption(
                    name: (opt as Map<String, dynamic>)['name'] ?? '',
                  ),
                )
                .toList() ??
            [];
        return Variant(name: variantData['name'] ?? '', options: options);
      }).toList();
    }
    return MenuItemModel(
      id: doc.id,
      restaurantId: data['restaurantId'] ?? '',
      itemName: data['itemName'] ?? '',
      description: data['description'] ?? '',
      price: (data['price'] ?? 0.0).toDouble(),
      imageUrl: data['imageUrl'] ?? '',
      isAvailable: data['availabilityStatus'] ?? false,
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
    };
  }
}
