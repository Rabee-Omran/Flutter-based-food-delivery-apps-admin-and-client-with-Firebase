import 'package:dartz/dartz.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/order_summary_entity.dart';
import '../../domain/repositories/orders_repository.dart';
import '../datasources/orders_remote_data_source.dart';

class OrdersRepositoryImpl implements OrdersRepository {
  final OrdersRemoteDataSource remoteDataSource;

  OrdersRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<OrderSummaryEntity>>> getUserOrders(
    String userId,
  ) async {
    try {
      final orders = await remoteDataSource.getUserOrders(userId);
      return Right(orders);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message ?? 'Server error'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Stream<Either<Failure, List<OrderSummaryEntity>>> watchUserOrders(
    String userId,
  ) {
    try {
      return remoteDataSource
          .watchUserOrders(userId)
          .map((orders) => Right<Failure, List<OrderSummaryEntity>>(orders))
          .handleError((error) {
            if (error is ServerException) {
              return Left<Failure, List<OrderSummaryEntity>>(
                ServerFailure(error.message ?? 'Unknown error'),
              );
            }
            return Left<Failure, List<OrderSummaryEntity>>(
              ServerFailure(error.toString()),
            );
          });
    } catch (e) {
      return Stream.value(Left(ServerFailure(e.toString())));
    }
  }
}
