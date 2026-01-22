import 'package:equatable/equatable.dart';

import 'order_item_entity.dart';

class OrderTrackingEntity extends Equatable {
  final String orderId;
  final String orderStatus;
  final String deliveryStatus;
  final DateTime? eta;
  final double? driverLat;
  final double? driverLng;
  final double? userLat;
  final double? userLng;
  final DateTime createdAt;
  final DateTime updatedAt;
  final double totalAmount;
  final List<OrderItemEntity> items;
  final String? cancellationReason;
  final String restaurantId;
  final String restaurantName;
  final bool hasReview;

  const OrderTrackingEntity({
    required this.orderId,
    required this.orderStatus,
    required this.deliveryStatus,
    this.eta,
    this.driverLat,
    this.driverLng,
    this.userLat,
    this.userLng,
    required this.createdAt,
    required this.updatedAt,
    required this.totalAmount,
    this.items = const [],
    this.cancellationReason,
    required this.restaurantId,
    required this.restaurantName,
    this.hasReview = false,
  });

  bool get hasDriverLocation => driverLat != null && driverLng != null;

  @override
  List<Object?> get props => [
    orderId,
    orderStatus,
    deliveryStatus,
    eta,
    driverLat,
    driverLng,
    userLat,
    userLng,
    createdAt,
    updatedAt,
    totalAmount,
    items,
    cancellationReason,
    restaurantId,
    restaurantName,
    hasReview,
  ];
}
