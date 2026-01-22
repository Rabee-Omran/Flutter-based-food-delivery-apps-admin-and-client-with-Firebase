import 'package:equatable/equatable.dart';

import 'driver_info.dart';

class OrderEntity extends Equatable {
  final String id;
  final String userId;
  final String restaurantId;
  final String? restaurantName;
  final double totalAmount;
  final String orderStatus; // pending|confirmed|delivered|canceled
  final String deliveryStatus; // assigned|on_the_way|delivered
  final DateTime createdAt;
  final DateTime updatedAt;
  final String deliveryAddress;
  final double? userLat;
  final double? userLng;
  final DateTime? estimatedDeliveryTime;
  final DriverInfo? driver;
  final String? cancellationReason;

  const OrderEntity({
    required this.id,
    required this.userId,
    required this.restaurantId,
    this.restaurantName,
    required this.totalAmount,
    required this.orderStatus,
    required this.deliveryStatus,
    required this.createdAt,
    required this.updatedAt,
    required this.deliveryAddress,
    this.userLat,
    this.userLng,
    this.estimatedDeliveryTime,
    this.driver,
    this.cancellationReason,
  });

  @override
  List<Object?> get props => [
    id,
    userId,
    restaurantId,
    restaurantName,
    totalAmount,
    orderStatus,
    deliveryStatus,
    createdAt,
    updatedAt,
    deliveryAddress,
    userLat,
    userLng,
    estimatedDeliveryTime,
    driver,
    cancellationReason,
  ];
}
