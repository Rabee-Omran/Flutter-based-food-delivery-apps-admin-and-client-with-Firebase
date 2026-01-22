import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/order.dart';
import 'driver_info_model.dart';

class OrderModel extends OrderEntity {
  const OrderModel({
    required super.id,
    required super.userId,
    required super.restaurantId,
    super.restaurantName,
    required super.totalAmount,
    required super.orderStatus,
    required super.deliveryStatus,
    required super.createdAt,
    required super.updatedAt,
    required super.deliveryAddress,
    super.userLat,
    super.userLng,
    super.estimatedDeliveryTime,
    super.driver,
    super.cancellationReason,
  });

  factory OrderModel.fromSnapshot(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;

    DriverInfoModel? driver;
    if (data['driver'] != null) {
      final driverData = data['driver'] as Map<String, dynamic>;
      driver = DriverInfoModel.fromJson(driverData);
    }

    return OrderModel(
      id: doc.id,
      userId: data['userId'] ?? '',
      restaurantId: data['restaurantId'] ?? '',
      restaurantName: data['restaurantName'] as String?,
      totalAmount: (data['totalAmount'] as num?)?.toDouble() ?? 0.0,
      orderStatus: data['orderStatus'] ?? 'pending',
      deliveryStatus: data['deliveryStatus'] ?? '',
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      updatedAt: (data['updatedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      deliveryAddress: data['deliveryAddress'] ?? '',
      userLat: (data['userLat'] as num?)?.toDouble(),
      userLng: (data['userLng'] as num?)?.toDouble(),
      estimatedDeliveryTime: (data['estimatedDeliveryTime'] as Timestamp?)
          ?.toDate(),
      driver: driver,
      cancellationReason: data['cancellationReason'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'restaurantId': restaurantId,
      if (restaurantName != null) 'restaurantName': restaurantName,
      'totalAmount': totalAmount,
      'orderStatus': orderStatus,
      'deliveryStatus': deliveryStatus,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
      'deliveryAddress': deliveryAddress,
      if (userLat != null) 'userLat': userLat,
      if (userLng != null) 'userLng': userLng,
      if (estimatedDeliveryTime != null)
        'estimatedDeliveryTime': Timestamp.fromDate(estimatedDeliveryTime!),
      if (driver != null) 'driver': (driver as DriverInfoModel).toJson(),
      if (cancellationReason != null) 'cancellationReason': cancellationReason,
    };
  }
}
