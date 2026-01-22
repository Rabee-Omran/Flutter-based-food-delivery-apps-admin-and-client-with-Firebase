import 'package:equatable/equatable.dart';

import 'payment_method.dart';

class OrderEntity extends Equatable {
  final String orderId;
  final String userId;
  final String restaurantId;
  final double totalAmount;
  final DateTime createdAt;
  final String address;
  final DateTime estimatedDeliveryTime;
  final String status;
  final PaymentMethod paymentMethod;

  const OrderEntity({
    required this.orderId,
    required this.userId,
    required this.restaurantId,
    required this.totalAmount,
    required this.createdAt,
    required this.address,
    required this.estimatedDeliveryTime,
    required this.status,
    required this.paymentMethod,
  });

  @override
  List<Object?> get props => [
    orderId,
    userId,
    restaurantId,
    totalAmount,
    createdAt,
    address,
    estimatedDeliveryTime,
    status,
    paymentMethod,
  ];
}
