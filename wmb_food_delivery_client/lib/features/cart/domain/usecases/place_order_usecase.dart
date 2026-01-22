import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/cart_item_entity.dart';
import '../entities/payment_method.dart';
import '../repositories/cart_repository.dart';

class PlaceOrderUseCase implements UseCase<String, PlaceOrderParams> {
  final CartRepository repository;

  PlaceOrderUseCase(this.repository);

  @override
  Future<Either<Failure, String>> call(PlaceOrderParams params) async {
    return await repository.placeOrder(params);
  }
}

class PlaceOrderParams extends Equatable {
  final String restaurantId;
  final String restaurantName;
  final String userId;
  final String address;
  final PaymentMethod paymentMethod;
  final List<CartItemEntity> items;
  final double totalAmount;
  final double? userLat;
  final double? userLng;

  const PlaceOrderParams({
    required this.restaurantId,
    required this.restaurantName,
    required this.userId,
    required this.address,
    required this.paymentMethod,
    required this.items,
    required this.totalAmount,
    this.userLat,
    this.userLng,
  });

  @override
  List<Object?> get props => [
    restaurantId,
    restaurantName,
    userId,
    address,
    paymentMethod,
    items,
    totalAmount,
    userLat,
    userLng,
  ];
}
