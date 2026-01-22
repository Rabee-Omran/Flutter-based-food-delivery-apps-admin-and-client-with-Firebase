import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../usecases/place_order_usecase.dart';

abstract class CartRepository {
  Future<Either<Failure, String>> placeOrder(PlaceOrderParams params);
}
