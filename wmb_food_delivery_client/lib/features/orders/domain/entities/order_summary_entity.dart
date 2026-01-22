import 'package:equatable/equatable.dart';

class OrderSummaryEntity extends Equatable {
  final String orderId;
  final String restaurantId;
  final String restaurantName;
  final double totalAmount;
  final DateTime createdAt;
  final String orderStatus;
  final String deliveryStatus;
  final double? userLat;
  final double? userLng;

  const OrderSummaryEntity({
    required this.orderId,
    required this.restaurantId,
    required this.restaurantName,
    required this.totalAmount,
    required this.createdAt,
    required this.orderStatus,
    required this.deliveryStatus,
    this.userLat,
    this.userLng,
  });

  @override
  List<Object?> get props => [
    orderId,
    restaurantId,
    restaurantName,
    totalAmount,
    createdAt,
    orderStatus,
    deliveryStatus,
    userLat,
    userLng,
  ];
}
