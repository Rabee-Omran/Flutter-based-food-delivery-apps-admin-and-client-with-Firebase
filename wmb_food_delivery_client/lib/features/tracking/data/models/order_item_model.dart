import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/order_item_entity.dart';
import '../../../cart/domain/entities/cart_item_entity.dart';

class OrderItemModel extends OrderItemEntity {
  const OrderItemModel({
    required super.menuId,
    required super.quantity,
    required super.price,
    required super.itemName,
    super.selectedVariants,
  });

  factory OrderItemModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    List<SelectedVariant> variantsList = [];
    if (data['selectedVariants'] != null && data['selectedVariants'] is List) {
      variantsList = (data['selectedVariants'] as List).map((v) {
        final variantData = v as Map<String, dynamic>;
        return SelectedVariant(
          variantName: variantData['variantName'] ?? '',
          selectedOption: variantData['selectedOption'] ?? '',
        );
      }).toList();
    }

    return OrderItemModel(
      menuId: data['menuId'] ?? '',
      quantity: (data['quantity'] as num?)?.toInt() ?? 0,
      price: (data['price'] as num?)?.toDouble() ?? 0.0,
      itemName: data['itemName'] ?? '',
      selectedVariants: variantsList,
    );
  }
}
