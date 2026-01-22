import 'package:equatable/equatable.dart';

abstract class ReviewEvent extends Equatable {
  const ReviewEvent();

  @override
  List<Object?> get props => [];
}

class RatingChanged extends ReviewEvent {
  final int rating;

  const RatingChanged(this.rating);

  @override
  List<Object?> get props => [rating];
}

class CommentChanged extends ReviewEvent {
  final String comment;

  const CommentChanged(this.comment);

  @override
  List<Object?> get props => [comment];
}

class ReviewSubmitted extends ReviewEvent {
  final String orderId;
  final String restaurantId;
  final String userId;

  const ReviewSubmitted({
    required this.orderId,
    required this.restaurantId,
    required this.userId,
  });

  @override
  List<Object?> get props => [orderId, restaurantId, userId];
}

class RestaurantReviewsRequested extends ReviewEvent {
  final String restaurantId;

  const RestaurantReviewsRequested(this.restaurantId);

  @override
  List<Object?> get props => [restaurantId];
}

