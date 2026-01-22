import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/order_entity.dart';

class OrderModel extends OrderEntity {
  const OrderModel({
    required super.orderId,
    required super.userId,
    required super.restaurantId,
    required super.totalAmount,
    required super.createdAt,
    required super.address,
    required super.estimatedDeliveryTime,
    required super.status,
    required super.paymentMethod,
  });

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'restaurantId': restaurantId,
      'orderStatus': status,
      'totalAmount': totalAmount,
      'createdAt': Timestamp.fromDate(createdAt),
      'deliveryAddress': address,
      'estimatedDeliveryTime': Timestamp.fromDate(estimatedDeliveryTime),
    };
  }

  Map<String, dynamic> toJsonWithExtras({
    required String restaurantName,
    double? userLat,
    double? userLng,
  }) {
    final json = toJson();
    json['restaurantName'] = restaurantName;
    if (userLat != null) json['userLat'] = userLat;
    if (userLng != null) json['userLng'] = userLng;
    return json;
  }
}
