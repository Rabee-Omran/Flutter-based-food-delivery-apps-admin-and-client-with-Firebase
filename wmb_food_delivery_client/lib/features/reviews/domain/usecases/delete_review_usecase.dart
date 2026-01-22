import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../repositories/reviews_repository.dart';

class DeleteReviewUseCase implements UseCase<void, DeleteReviewParams> {
  final ReviewsRepository repository;

  DeleteReviewUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(DeleteReviewParams params) async {
    return await repository.deleteReview(
      params.reviewId,
      params.restaurantId,
    );
  }
}

class DeleteReviewParams extends Equatable {
  final String reviewId;
  final String restaurantId;

  const DeleteReviewParams({
    required this.reviewId,
    required this.restaurantId,
  });

  @override
  List<Object?> get props => [reviewId, restaurantId];
}

