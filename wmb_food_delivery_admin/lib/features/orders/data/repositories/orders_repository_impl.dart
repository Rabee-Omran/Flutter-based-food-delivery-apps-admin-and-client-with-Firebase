import 'package:dartz/dartz.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/driver_info.dart';
import '../../domain/entities/order.dart';
import '../../domain/entities/order_item.dart';
import '../../domain/repositories/orders_repository.dart';
import '../datasources/orders_remote_data_source.dart';
import '../models/driver_info_model.dart';

class OrdersRepositoryImpl implements OrdersRepository {
  final OrdersRemoteDataSource remoteDataSource;

  OrdersRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<OrderEntity>>> getOrders() async {
    try {
      final remoteOrders = await remoteDataSource.getOrders();
      return Right(remoteOrders);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message ?? 'Unknown error'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Stream<Either<Failure, List<OrderEntity>>> watchOrders() {
    try {
      return remoteDataSource
          .watchOrders()
          .map((orders) => Right<Failure, List<OrderEntity>>(orders))
          .handleError((error) {
            if (error is ServerException) {
              return Left<Failure, List<OrderEntity>>(
                ServerFailure(error.message ?? 'Unknown error'),
              );
            }
            return Left<Failure, List<OrderEntity>>(
              ServerFailure(error.toString()),
            );
          });
    } catch (e) {
      return Stream.value(Left(ServerFailure(e.toString())));
    }
  }

  @override
  Future<Either<Failure, List<OrderItemEntity>>> getOrderItems(
    String orderId,
  ) async {
    try {
      final remoteItems = await remoteDataSource.getOrderItems(orderId);
      return Right(remoteItems);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message ?? 'Unknown error'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateOrderStatus(
    String orderId,
    String status,
    String? cancellationReason,
  ) async {
    try {
      await remoteDataSource.updateOrderStatus(
        orderId,
        status,
        cancellationReason,
      );
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message ?? 'Unknown error'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateDeliveryStatus(
    String orderId,
    String status,
    String? cancellationReason,
  ) async {
    try {
      await remoteDataSource.updateDeliveryStatus(
        orderId,
        status,
        cancellationReason,
      );
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message ?? 'Unknown error'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> assignDriver(
    String orderId,
    DriverInfo driver,
  ) async {
    try {
      final driverModel = DriverInfoModel(
        id: driver.id,
        name: driver.name,
        phone: driver.phone,
        lat: driver.lat,
        lng: driver.lng,
      );
      await remoteDataSource.assignDriver(orderId, driverModel.toJson());
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message ?? 'Unknown error'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateDriverLocation(
    String orderId,
    double lat,
    double lng,
  ) async {
    try {
      await remoteDataSource.updateDriverLocation(orderId, lat, lng);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message ?? 'Unknown error'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateETA(String orderId, DateTime eta) async {
    try {
      await remoteDataSource.updateETA(orderId, eta);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message ?? 'Unknown error'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
