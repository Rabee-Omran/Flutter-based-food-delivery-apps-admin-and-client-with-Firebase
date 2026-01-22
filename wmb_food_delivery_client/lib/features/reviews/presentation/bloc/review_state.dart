import 'package:equatable/equatable.dart';

import '../../domain/entities/review_entity.dart';

abstract class ReviewState extends Equatable {
  const ReviewState();

  @override
  List<Object?> get props => [];
}

class ReviewInitial extends ReviewState {
  final int rating;
  final String comment;

  const ReviewInitial({
    this.rating = 0,
    this.comment = '',
  });

  @override
  List<Object?> get props => [rating, comment];

  ReviewInitial copyWith({
    int? rating,
    String? comment,
  }) {
    return ReviewInitial(
      rating: rating ?? this.rating,
      comment: comment ?? this.comment,
    );
  }
}

class ReviewLoading extends ReviewState {}

class ReviewLoaded extends ReviewState {}

class ReviewError extends ReviewState {
  final String message;

  const ReviewError(this.message);

  @override
  List<Object?> get props => [message];
}

class RestaurantReviewsLoading extends ReviewState {}

class RestaurantReviewsLoaded extends ReviewState {
  final List<ReviewEntity> reviews;

  const RestaurantReviewsLoaded(this.reviews);

  @override
  List<Object?> get props => [reviews];
}

class RestaurantReviewsError extends ReviewState {
  final String message;

  const RestaurantReviewsError(this.message);

  @override
  List<Object?> get props => [message];
}

