import 'package:dartz/dartz.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/repositories/cart_repository.dart';
import '../../domain/usecases/place_order_usecase.dart';
import '../datasources/cart_remote_data_source.dart';
import '../models/cart_item_model.dart';

class CartRepositoryImpl implements CartRepository {
  final CartRemoteDataSource remoteDataSource;

  CartRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, String>> placeOrder(PlaceOrderParams params) async {
    try {
      final itemModels = params.items
          .map((e) => CartItemModel.fromEntity(e))
          .toList();

      final orderId = await remoteDataSource.placeOrder(
        userId: params.userId,
        restaurantId: params.restaurantId,
        restaurantName: params.restaurantName,
        address: params.address,
        paymentMethod: params.paymentMethod,
        totalAmount: params.totalAmount,
        items: itemModels,
        userLat: params.userLat,
        userLng: params.userLng,
      );
      return Right(orderId);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message ?? 'Server Error'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
