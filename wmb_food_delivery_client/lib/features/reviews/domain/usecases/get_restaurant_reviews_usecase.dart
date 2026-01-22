import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/review_entity.dart';
import '../repositories/reviews_repository.dart';

class GetRestaurantReviewsUseCase
    implements UseCase<List<ReviewEntity>, GetRestaurantReviewsParams> {
  final ReviewsRepository repository;

  GetRestaurantReviewsUseCase(this.repository);

  @override
  Future<Either<Failure, List<ReviewEntity>>> call(
    GetRestaurantReviewsParams params,
  ) async {
    return await repository.getRestaurantReviews(params.restaurantId);
  }
}

class GetRestaurantReviewsParams extends Equatable {
  final String restaurantId;

  const GetRestaurantReviewsParams({required this.restaurantId});

  @override
  List<Object?> get props => [restaurantId];
}
