import 'package:equatable/equatable.dart';

import '../../domain/entities/cart_item_entity.dart';
import '../../domain/entities/payment_method.dart';

abstract class CartState extends Equatable {
  const CartState();

  @override
  List<Object?> get props => [];
}

class CartInitial extends CartState {}

class CartLoading extends CartState {}

class CartLoaded extends CartState {
  final List<CartItemEntity> items;
  final double subtotal;
  final double total;
  final String? address;
  final PaymentMethod paymentMethod;
  final DateTime? estimatedDeliveryTime;
  final String? restaurantId;
  final String? restaurantName;
  final double? userLat;
  final double? userLng;

  const CartLoaded({
    this.items = const [],
    this.subtotal = 0,
    this.total = 0,
    this.address,
    this.paymentMethod = PaymentMethod.cash,
    this.estimatedDeliveryTime,
    this.restaurantId,
    this.restaurantName,
    this.userLat,
    this.userLng,
  });

  CartLoaded copyWith({
    List<CartItemEntity>? items,
    double? subtotal,
    double? total,
    String? address,
    PaymentMethod? paymentMethod,
    DateTime? estimatedDeliveryTime,
    String? restaurantId,
    String? restaurantName,
    double? userLat,
    double? userLng,
  }) {
    return CartLoaded(
      items: items ?? this.items,
      subtotal: subtotal ?? this.subtotal,
      total: total ?? this.total,
      address: address ?? this.address,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      estimatedDeliveryTime:
          estimatedDeliveryTime ?? this.estimatedDeliveryTime,
      restaurantId: restaurantId ?? this.restaurantId,
      restaurantName: restaurantName ?? this.restaurantName,
      userLat: userLat ?? this.userLat,
      userLng: userLng ?? this.userLng,
    );
  }

  @override
  List<Object?> get props => [
    items,
    subtotal,
    total,
    address,
    userLat,
    userLng,
    paymentMethod,
    estimatedDeliveryTime,
    restaurantId,
    restaurantName,
  ];
}

class CartError extends CartState {
  final String message;

  const CartError(this.message);

  @override
  List<Object?> get props => [message];
}

class OrderSuccess extends CartState {
  final String orderId;

  const OrderSuccess(this.orderId);

  @override
  List<Object?> get props => [orderId];
}
