import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/error/exceptions.dart';
import '../models/order_item_model.dart';
import '../models/order_model.dart';
import 'orders_remote_data_source.dart';

class OrdersRemoteDataSourceImpl implements OrdersRemoteDataSource {
  final FirebaseFirestore firestore;

  OrdersRemoteDataSourceImpl({required this.firestore});

  @override
  Future<List<OrderModel>> getOrders() async {
    try {
      final querySnapshot = await firestore
          .collection('orders')
          .orderBy('createdAt', descending: true)
          .get();

      return querySnapshot.docs
          .map((doc) => OrderModel.fromSnapshot(doc))
          .toList();
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Stream<List<OrderModel>> watchOrders() {
    try {
      return firestore
          .collection('orders')
          .orderBy('createdAt', descending: true)
          .snapshots()
          .map(
            (snapshot) => snapshot.docs
                .map((doc) => OrderModel.fromSnapshot(doc))
                .toList(),
          );
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<List<OrderItemModel>> getOrderItems(String orderId) async {
    try {
      final querySnapshot = await firestore
          .collection('orders')
          .doc(orderId)
          .collection('items')
          .get();

      return querySnapshot.docs
          .map((doc) => OrderItemModel.fromMap(doc.data()))
          .toList();
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<void> updateOrderStatus(
    String orderId,
    String status,
    String? cancellationReason,
  ) async {
    try {
      final updateData = {
        'orderStatus': status,
        'updatedAt': FieldValue.serverTimestamp(),
      };
      
      if (cancellationReason != null) {
        updateData['cancellationReason'] = cancellationReason;
      }
      
      await firestore.collection('orders').doc(orderId).update(updateData);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<void> updateDeliveryStatus(
    String orderId,
    String status,
    String? cancellationReason,
  ) async {
    try {
      final updateData = {
        'deliveryStatus': status,
        'updatedAt': FieldValue.serverTimestamp(),
      };
      
      if (cancellationReason != null) {
        updateData['cancellationReason'] = cancellationReason;
      }
      
      await firestore.collection('orders').doc(orderId).update(updateData);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<void> assignDriver(
    String orderId,
    Map<String, dynamic> driverData,
  ) async {
    try {
      await firestore.collection('orders').doc(orderId).update({
        'driver': driverData,
        'deliveryStatus': 'assigned',
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<void> updateDriverLocation(
    String orderId,
    double lat,
    double lng,
  ) async {
    try {
      await firestore.collection('orders').doc(orderId).update({
        'driver.lat': lat,
        'driver.lng': lng,
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<void> updateETA(String orderId, DateTime eta) async {
    try {
      await firestore.collection('orders').doc(orderId).update({
        'estimatedDeliveryTime': Timestamp.fromDate(eta),
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
