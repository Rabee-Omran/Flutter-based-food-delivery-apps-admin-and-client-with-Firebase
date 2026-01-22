import '../../domain/entities/cart_item_entity.dart';

class CartItemModel extends CartItemEntity {
  const CartItemModel({
    required super.menuId,
    required super.restaurantId,
    required super.name,
    required super.imageUrl,
    required super.price,
    required super.quantity,
    super.selectedVariants,
  });

  factory CartItemModel.fromEntity(CartItemEntity entity) {
    return CartItemModel(
      menuId: entity.menuId,
      restaurantId: entity.restaurantId,
      name: entity.name,
      imageUrl: entity.imageUrl,
      price: entity.price,
      quantity: entity.quantity,
      selectedVariants: entity.selectedVariants,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'menuId': menuId,
      'restaurantId': restaurantId,
      'itemName': name,
      'imageUrl': imageUrl,
      'price': price,
      'quantity': quantity,
      'selectedVariants': selectedVariants
          .map((v) => {
                'variantName': v.variantName,
                'selectedOption': v.selectedOption,
              })
          .toList(),
    };
  }
}
