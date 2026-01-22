import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/error/exceptions.dart';
import '../../domain/entities/payment_method.dart';
import '../models/cart_item_model.dart';
import '../models/order_model.dart';
import 'cart_remote_data_source.dart';

class CartRemoteDataSourceImpl implements CartRemoteDataSource {
  final FirebaseFirestore firestore;

  CartRemoteDataSourceImpl({required this.firestore});

  @override
  Future<String> placeOrder({
    required String userId,
    required String restaurantId,
    required String restaurantName,
    required String address,
    required PaymentMethod paymentMethod,
    required double totalAmount,
    required List<CartItemModel> items,
    double? userLat,
    double? userLng,
  }) async {
    try {
      final batch = firestore.batch();

      final orderRef = firestore.collection('orders').doc();
      final now = DateTime.now();
      final eta = now.add(const Duration(minutes: 35));

      final orderModel = OrderModel(
        orderId: orderRef.id,
        userId: userId,
        restaurantId: restaurantId,
        totalAmount: totalAmount,
        createdAt: now,
        address: address,
        estimatedDeliveryTime: eta,
        status: 'pending',
        paymentMethod: paymentMethod,
      );

      batch.set(
        orderRef,
        orderModel.toJsonWithExtras(
          restaurantName: restaurantName,
          userLat: userLat,
          userLng: userLng,
        ),
      );

      for (final item in items) {
        final itemRef = orderRef.collection('items').doc();
        batch.set(itemRef, item.toJson());
      }

      final paymentRef = orderRef.collection('payment').doc();
      batch.set(paymentRef, {
        'paymentMethod': paymentMethod.toSerialization,
        'paymentStatus': 'pending',
        'transactionId': null,
        'amount': totalAmount,
        'paidAt': null,
      });

      final deliveryRef = orderRef.collection('delivery').doc('info');
      batch.set(deliveryRef, {
        'driverId': null,
        'deliveryStatus': 'assigned',
        'estimatedTime': Timestamp.fromDate(eta),
        'actualTime': null,
      });

      await batch.commit();
      return orderRef.id;
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
