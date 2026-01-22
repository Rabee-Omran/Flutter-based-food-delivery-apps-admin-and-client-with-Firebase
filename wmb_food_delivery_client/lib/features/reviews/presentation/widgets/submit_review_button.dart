import 'package:flutter/material.dart';
import 'package:wmb_food_delivery/core/widgets/loading_widget.dart';

import '../../../../core/l10n/l10n_extension.dart';
import '../../../../core/theme/color_schemes.dart';

class SubmitReviewButton extends StatelessWidget {
  final VoidCallback onPressed;
  final bool isEnabled;
  final bool isLoading;

  const SubmitReviewButton({
    super.key,
    required this.onPressed,
    required this.isEnabled,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: isEnabled && !isLoading ? onPressed : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          disabledBackgroundColor: AppColors.textSecondary.withValues(
            alpha: 0.3,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: isLoading
            ? const SizedBox(height: 24, width: 24, child: LoadingWidget())
            : Text(
                context.l10n.submitReview,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.white,
                ),
              ),
      ),
    );
  }
}
