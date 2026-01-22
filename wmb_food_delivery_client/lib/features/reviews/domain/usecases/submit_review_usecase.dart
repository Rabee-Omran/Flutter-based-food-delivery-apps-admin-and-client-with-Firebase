import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../repositories/reviews_repository.dart';

class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}

class SubmitReviewUseCase implements UseCase<void, SubmitReviewParams> {
  final ReviewsRepository repository;

  SubmitReviewUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(SubmitReviewParams params) async {
    // Domain-side validation
    if (params.rating < 1 || params.rating > 5) {
      return const Left(ValidationFailure('Rating must be between 1 and 5'));
    }

    if (params.comment != null && params.comment!.length > 300) {
      return const Left(ValidationFailure('Comment cannot exceed 300 characters'));
    }

    return await repository.submitReview(params);
  }
}

class SubmitReviewParams extends Equatable {
  final String orderId;
  final String restaurantId;
  final String userId;
  final int rating;
  final String? comment;

  const SubmitReviewParams({
    required this.orderId,
    required this.restaurantId,
    required this.userId,
    required this.rating,
    this.comment,
  });

  @override
  List<Object?> get props => [orderId, restaurantId, userId, rating, comment];
}
