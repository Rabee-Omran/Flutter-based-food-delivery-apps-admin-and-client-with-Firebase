import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_restaurant_reviews_usecase.dart';
import '../../domain/usecases/submit_review_usecase.dart';
import 'review_event.dart';
import 'review_state.dart';

class ReviewBloc extends Bloc<ReviewEvent, ReviewState> {
  final SubmitReviewUseCase submitReviewUseCase;
  final GetRestaurantReviewsUseCase getRestaurantReviewsUseCase;

  ReviewBloc({
    required this.submitReviewUseCase,
    required this.getRestaurantReviewsUseCase,
  }) : super(const ReviewInitial()) {
    on<RatingChanged>(_onRatingChanged);
    on<CommentChanged>(_onCommentChanged);
    on<ReviewSubmitted>(_onReviewSubmitted);
    on<RestaurantReviewsRequested>(_onRestaurantReviewsRequested);
  }

  void _onRatingChanged(RatingChanged event, Emitter<ReviewState> emit) {
    if (state is ReviewInitial) {
      emit((state as ReviewInitial).copyWith(rating: event.rating));
    }
  }

  void _onCommentChanged(CommentChanged event, Emitter<ReviewState> emit) {
    if (state is ReviewInitial) {
      emit((state as ReviewInitial).copyWith(comment: event.comment));
    }
  }

  Future<void> _onReviewSubmitted(
    ReviewSubmitted event,
    Emitter<ReviewState> emit,
  ) async {
    if (state is! ReviewInitial) return;

    final currentState = state as ReviewInitial;

    // Validate rating
    if (currentState.rating == 0) {
      emit(const ReviewError('Please select a rating'));
      emit(currentState);
      return;
    }

    emit(ReviewLoading());

    final params = SubmitReviewParams(
      orderId: event.orderId,
      restaurantId: event.restaurantId,
      userId: event.userId,
      rating: currentState.rating,
      comment:
          currentState.comment.isEmpty ? null : currentState.comment.trim(),
    );

    final result = await submitReviewUseCase(params);

    result.fold(
      (failure) {
        emit(ReviewError(failure.message));
        emit(currentState);
      },
      (_) => emit(ReviewLoaded()),
    );
  }

  Future<void> _onRestaurantReviewsRequested(
    RestaurantReviewsRequested event,
    Emitter<ReviewState> emit,
  ) async {
    emit(RestaurantReviewsLoading());

    final params = GetRestaurantReviewsParams(restaurantId: event.restaurantId);
    final result = await getRestaurantReviewsUseCase(params);

    result.fold(
      (failure) => emit(RestaurantReviewsError(failure.message)),
      (reviews) => emit(RestaurantReviewsLoaded(reviews)),
    );
  }
}

