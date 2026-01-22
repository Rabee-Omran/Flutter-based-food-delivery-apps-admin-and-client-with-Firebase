import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/order_summary_entity.dart';

class OrderSummaryModel extends OrderSummaryEntity {
  const OrderSummaryModel({
    required super.orderId,
    required super.restaurantId,
    required super.restaurantName,
    required super.totalAmount,
    required super.createdAt,
    required super.orderStatus,
    required super.deliveryStatus,
    super.userLat,
    super.userLng,
  });

  factory OrderSummaryModel.fromFirestore(DocumentSnapshot doc) {
    try {
      final data = doc.data() as Map<String, dynamic>? ?? {};

      return OrderSummaryModel(
        orderId: doc.id,
        restaurantId: data['restaurantId']?.toString() ?? '',
        restaurantName:
            data['restaurantName']?.toString() ?? 'Unknown Restaurant',
        totalAmount: _toDouble(data['totalAmount']),
        createdAt: _toDateTime(data['createdAt']),
        orderStatus: data['orderStatus']?.toString() ?? 'pending',
        deliveryStatus: data['deliveryStatus']?.toString() ?? 'assigned',
        userLat: _numToDouble(data['userLat']),
        userLng: _numToDouble(data['userLng']),
      );
    } catch (e) {
      // Return a basic model if parsing fails to avoid breaking the whole list
      return OrderSummaryModel(
        orderId: doc.id,
        restaurantId: '',
        restaurantName: 'Error parsing order',
        totalAmount: 0,
        createdAt: DateTime.now(),
        orderStatus: 'error',
        deliveryStatus: 'error',
      );
    }
  }

  static double _toDouble(dynamic value) {
    if (value is num) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? 0.0;
    return 0.0;
  }

  static double? _numToDouble(dynamic value) {
    if (value is num) return value.toDouble();
    if (value is String) return double.tryParse(value);
    return null;
  }

  static DateTime _toDateTime(dynamic value) {
    if (value is Timestamp) return value.toDate();
    if (value is String) return DateTime.tryParse(value) ?? DateTime.now();
    if (value is int) return DateTime.fromMillisecondsSinceEpoch(value);
    return DateTime.now();
  }
}
