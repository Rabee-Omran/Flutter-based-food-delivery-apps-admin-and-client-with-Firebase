import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../repositories/orders_repository.dart';

class UpdateETAUseCase {
  final OrdersRepository repository;

  UpdateETAUseCase(this.repository);

  Future<Either<Failure, void>> call(UpdateETAParams params) async {
    return await repository.updateETA(params.orderId, params.eta);
  }
}

class UpdateETAParams extends Equatable {
  final String orderId;
  final DateTime eta;

  const UpdateETAParams({required this.orderId, required this.eta});

  @override
  List<Object?> get props => [orderId, eta];
}
