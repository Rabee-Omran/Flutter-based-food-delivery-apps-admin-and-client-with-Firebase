import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../entities/driver_info.dart';
import '../repositories/orders_repository.dart';

class AssignDriverUseCase {
  final OrdersRepository repository;

  AssignDriverUseCase(this.repository);

  Future<Either<Failure, void>> call(AssignDriverParams params) async {
    return await repository.assignDriver(params.orderId, params.driver);
  }
}

class AssignDriverParams extends Equatable {
  final String orderId;
  final DriverInfo driver;

  const AssignDriverParams({required this.orderId, required this.driver});

  @override
  List<Object?> get props => [orderId, driver];
}
