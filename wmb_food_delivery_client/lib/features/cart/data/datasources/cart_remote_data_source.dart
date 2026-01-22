import '../../domain/entities/payment_method.dart';
import '../models/cart_item_model.dart';

abstract class CartRemoteDataSource {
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
  });
}
