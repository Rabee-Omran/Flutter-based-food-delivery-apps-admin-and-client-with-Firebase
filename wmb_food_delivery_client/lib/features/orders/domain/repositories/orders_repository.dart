import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/order_summary_entity.dart';

abstract class OrdersRepository {
  Future<Either<Failure, List<OrderSummaryEntity>>> getUserOrders(
    String userId,
  );
  Stream<Either<Failure, List<OrderSummaryEntity>>> watchUserOrders(
    String userId,
  );
}
