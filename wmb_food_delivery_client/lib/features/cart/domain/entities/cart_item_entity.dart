import 'package:equatable/equatable.dart';

class SelectedVariant extends Equatable {
  final String variantName;
  final String selectedOption;

  const SelectedVariant({
    required this.variantName,
    required this.selectedOption,
  });

  @override
  List<Object?> get props => [variantName, selectedOption];
}

class CartItemEntity extends Equatable {
  final String menuId;
  final String restaurantId;
  final String name;
  final String imageUrl;
  final double price;
  final int quantity;
  final List<SelectedVariant> selectedVariants;

  const CartItemEntity({
    required this.menuId,
    required this.restaurantId,
    required this.name,
    required this.imageUrl,
    required this.price,
    required this.quantity,
    this.selectedVariants = const [],
  });

  double get totalPrice => price * quantity;

  CartItemEntity copyWith({
    String? menuId,
    String? restaurantId,
    String? name,
    String? imageUrl,
    double? price,
    int? quantity,
    List<SelectedVariant>? selectedVariants,
  }) {
    return CartItemEntity(
      menuId: menuId ?? this.menuId,
      restaurantId: restaurantId ?? this.restaurantId,
      name: name ?? this.name,
      imageUrl: imageUrl ?? this.imageUrl,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
      selectedVariants: selectedVariants ?? this.selectedVariants,
    );
  }

  @override
  List<Object?> get props => [
    menuId,
    restaurantId,
    name,
    imageUrl,
    price,
    quantity,
    selectedVariants,
  ];
}
