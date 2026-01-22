import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/order_summary_entity.dart';
import '../repositories/orders_repository.dart';

class GetUserOrdersUseCase
    implements UseCase<List<OrderSummaryEntity>, String> {
  final OrdersRepository repository;

  GetUserOrdersUseCase(this.repository);

  @override
  Future<Either<Failure, List<OrderSummaryEntity>>> call(String userId) async {
    return await repository.getUserOrders(userId);
  }
}
