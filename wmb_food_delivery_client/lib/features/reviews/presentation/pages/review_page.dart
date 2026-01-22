import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/service_locator.dart';
import '../../../../core/l10n/l10n_extension.dart';
import '../../../../core/theme/color_schemes.dart';
import '../../../../core/utils/session_manager.dart';
import '../../../../core/utils/snackbar_utils.dart';
import '../bloc/review_bloc.dart';
import '../bloc/review_event.dart';
import '../bloc/review_state.dart';
import '../widgets/rating_stars.dart';
import '../widgets/review_comment_field.dart';
import '../widgets/submit_review_button.dart';

class ReviewPage extends StatefulWidget {
  final String orderId;
  final String restaurantId;
  final String restaurantName;

  const ReviewPage({
    super.key,
    required this.orderId,
    required this.restaurantId,
    required this.restaurantName,
  });

  @override
  State<ReviewPage> createState() => _ReviewPageState();
}

class _ReviewPageState extends State<ReviewPage> {
  final TextEditingController _commentController = TextEditingController();

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<ReviewBloc>(),
      child: Scaffold(
        appBar: AppBar(title: Text(context.l10n.leaveReview)),
        body: BlocConsumer<ReviewBloc, ReviewState>(
          listener: (context, state) {
            if (state is ReviewError) {
              SnackBarUtils.showError(
                context,
                context.translateError(state.message),
              );
            } else if (state is ReviewLoaded) {
              SnackBarUtils.showSuccess(
                context,
                context.l10n.reviewSubmittedSuccess,
              );
              context.pop();
            }
          },
          builder: (context, state) {
            final isLoading = state is ReviewLoading;
            final rating = state is ReviewInitial ? state.rating : 0;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Restaurant info
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.restaurant,
                          size: 48,
                          color: AppColors.primary,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          widget.restaurantName,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          context.l10n.reviewSubtitle,
                          style: Theme.of(
                            context,
                          ).textTheme.bodyMedium?.copyWith(fontSize: 14),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Rating section
                  Text(
                    context.l10n.rateYourExperience,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  RatingStars(
                    rating: rating,
                    onRatingChanged: (newRating) {
                      context.read<ReviewBloc>().add(RatingChanged(newRating));
                    },
                  ),
                  if (rating > 0)
                    Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Text(
                        _getRatingLabel(context, rating),
                        style: const TextStyle(
                          fontSize: 16,
                          color: AppColors.primary,
                          fontWeight: FontWeight.w500,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  const SizedBox(height: 32),

                  // Comment section
                  Text(
                    context.l10n.reviewComment,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ReviewCommentField(
                    controller: _commentController,
                    onChanged: (comment) {
                      context.read<ReviewBloc>().add(CommentChanged(comment));
                    },
                  ),
                  const SizedBox(height: 32),

                  // Submit button
                  SubmitReviewButton(
                    onPressed: () {
                      final userId = sl<SessionManager>().getUserId() ?? '';
                      if (userId.isEmpty) {
                        SnackBarUtils.showError(
                          context,
                          context.l10n.cartErrorUserNotLoggedIn,
                        );
                        return;
                      }

                      context.read<ReviewBloc>().add(
                        ReviewSubmitted(
                          orderId: widget.orderId,
                          restaurantId: widget.restaurantId,
                          userId: userId,
                        ),
                      );
                    },
                    isEnabled: rating > 0,
                    isLoading: isLoading,
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  String _getRatingLabel(BuildContext context, int rating) {
    switch (rating) {
      case 1:
        return context.l10n.ratingPoor;
      case 2:
        return context.l10n.ratingFair;
      case 3:
        return context.l10n.ratingGood;
      case 4:
        return context.l10n.ratingVeryGood;
      case 5:
        return context.l10n.ratingExcellent;
      default:
        return '';
    }
  }
}
