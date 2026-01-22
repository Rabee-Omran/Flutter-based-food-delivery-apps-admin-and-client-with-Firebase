import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/order_item_entity.dart';
import '../../domain/entities/order_tracking_entity.dart';

class OrderTrackingModel extends OrderTrackingEntity {
  const OrderTrackingModel({
    required super.orderId,
    required super.orderStatus,
    required super.deliveryStatus,
    super.eta,
    super.driverLat,
    super.driverLng,
    super.userLat,
    super.userLng,
    required super.createdAt,
    required super.updatedAt,
    required super.totalAmount,
    super.items,
    super.cancellationReason,
    required super.restaurantId,
    required super.restaurantName,
    super.hasReview,
  });

  factory OrderTrackingModel.fromFirestore(
    DocumentSnapshot doc,
    List<OrderItemEntity> items,
  ) {
    final data = doc.data() as Map<String, dynamic>;

    return OrderTrackingModel(
      orderId: doc.id,
      orderStatus: data['orderStatus'] ?? 'pending',
      deliveryStatus: data['deliveryStatus'] ?? 'pending',
      eta: data['estimatedDeliveryTime'] != null
          ? (data['estimatedDeliveryTime'] as Timestamp).toDate()
          : null,
      driverLat: data['driver']?['lat'] as double?,
      driverLng: data['driver']?['lng'] as double?,
      userLat: (data['userLat'] as num?)?.toDouble(),
      userLng: (data['userLng'] as num?)?.toDouble(),
      createdAt: data['createdAt'] != null
          ? (data['createdAt'] as Timestamp).toDate()
          : DateTime.now(),
      updatedAt: data['updatedAt'] != null
          ? (data['updatedAt'] as Timestamp).toDate()
          : DateTime.now(),
      totalAmount: (data['totalAmount'] as num?)?.toDouble() ?? 0.0,
      items: items,
      cancellationReason: data['cancellationReason'] as String?,
      restaurantId: data['restaurantId'] as String? ?? '',
      restaurantName: data['restaurantName'] as String? ?? '',
      hasReview: data['hasReview'] as bool? ?? false,
    );
  }
}
