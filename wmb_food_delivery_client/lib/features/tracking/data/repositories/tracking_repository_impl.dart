import 'dart:async';

import 'package:dartz/dartz.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/order_tracking_entity.dart';
import '../../domain/repositories/tracking_repository.dart';
import '../datasources/tracking_remote_data_source.dart';

class TrackingRepositoryImpl implements TrackingRepository {
  final TrackingRemoteDataSource remoteDataSource;

  TrackingRepositoryImpl(this.remoteDataSource);

  @override
  Stream<Either<Failure, OrderTrackingEntity>> watchOrder(String orderId) {
    final controller = StreamController<Either<Failure, OrderTrackingEntity>>();

    remoteDataSource
        .watchOrder(orderId)
        .listen(
          (model) {
            controller.add(Right(model));
          },
          onError: (error) {
            if (error is ServerException) {
              controller.add(
                Left(ServerFailure(error.message ?? 'Server error')),
              );
            } else {
              controller.add(const Left(ServerFailure('Unknown error occurred')));
            }
          },
          onDone: () {
            controller.close();
          },
        );

    return controller.stream;
  }
}
