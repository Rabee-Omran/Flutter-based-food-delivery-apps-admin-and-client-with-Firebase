import 'package:equatable/equatable.dart';

import '../../domain/entities/cart_item_entity.dart';
import '../../domain/entities/payment_method.dart';

abstract class CartEvent extends Equatable {
  const CartEvent();

  @override
  List<Object?> get props => [];
}

class CartItemAdded extends CartEvent {
  final CartItemEntity item;
  final String? restaurantName;

  const CartItemAdded(this.item, {this.restaurantName});

  @override
  List<Object?> get props => [item, restaurantName];
}

class CartItemQuantityUpdated extends CartEvent {
  final String menuId;
  final int quantity;
  final List<SelectedVariant> selectedVariants;

  const CartItemQuantityUpdated(
    this.menuId,
    this.quantity, {
    this.selectedVariants = const [],
  });

  @override
  List<Object?> get props => [menuId, quantity, selectedVariants];
}

class CartItemRemoved extends CartEvent {
  final String menuId;
  final List<SelectedVariant> selectedVariants;

  const CartItemRemoved(
    this.menuId, {
    this.selectedVariants = const [],
  });

  @override
  List<Object?> get props => [menuId, selectedVariants];
}

class CartCleared extends CartEvent {}

class CheckoutStarted extends CartEvent {}

class CheckoutAddressChanged extends CartEvent {
  final String address;

  const CheckoutAddressChanged(this.address);

  @override
  List<Object?> get props => [address];
}

class CheckoutPaymentMethodChanged extends CartEvent {
  final PaymentMethod method;

  const CheckoutPaymentMethodChanged(this.method);

  @override
  List<Object?> get props => [method];
}

class CheckoutLocationChanged extends CartEvent {
  final double lat;
  final double lng;

  const CheckoutLocationChanged({required this.lat, required this.lng});

  @override
  List<Object?> get props => [lat, lng];
}

class PlaceOrderSubmitted extends CartEvent {}
