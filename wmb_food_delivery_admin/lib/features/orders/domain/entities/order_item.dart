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

class OrderItemEntity extends Equatable {
  final String menuId;
  final int quantity;
  final double price;
  final String itemName;
  final List<SelectedVariant> selectedVariants;

  const OrderItemEntity({
    required this.menuId,
    required this.quantity,
    required this.price,
    required this.itemName,
    this.selectedVariants = const [],
  });

  @override
  List<Object?> get props => [
    menuId,
    quantity,
    price,
    itemName,
    selectedVariants,
  ];
}
