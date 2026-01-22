import '../../domain/entities/order_item.dart';

class OrderItemModel extends OrderItemEntity {
  const OrderItemModel({
    required super.menuId,
    required super.quantity,
    required super.price,
    required super.itemName,
    super.selectedVariants,
  });

  factory OrderItemModel.fromMap(Map<String, dynamic> data) {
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

  Map<String, dynamic> toJson() {
    return {
      'menuId': menuId,
      'quantity': quantity,
      'price': price,
      'itemName': itemName,
      'selectedVariants': selectedVariants
          .map(
            (v) => {
              'variantName': v.variantName,
              'selectedOption': v.selectedOption,
            },
          )
          .toList(),
    };
  }
}
