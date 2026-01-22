import 'package:flutter/material.dart';

import '../../../../core/l10n/l10n_extension.dart';
import '../../../../core/theme/color_schemes.dart';
import '../../../../core/utils/datetime_helper.dart';

class EtaBadge extends StatelessWidget {
  final DateTime? eta;

  const EtaBadge({super.key, this.eta});

  String _formatEta(BuildContext context, DateTime eta) {
    final now = DateTime.now();
    final difference = eta.difference(now);

    // Ensure ETA is never negative - show 0 if time has passed
    if (difference.isNegative) {
      return '0 ${context.l10n.minute}';
    }

    if (difference.inMinutes < 60) {
      return '${difference.inMinutes} ${context.l10n.minute}';
    } else if (difference.inHours < 24) {
      return '${difference.inHours} ${context.l10n.hour} ${difference.inMinutes % 60} ${context.l10n.minute}';
    } else {
      return DateTimeHelper.formatShortDateWithTime(context, eta);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Theme.of(context).primaryColor,
            Theme.of(context).primaryColor.withValues(alpha: 0.8),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).primaryColor.withValues(alpha: 0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: AppColors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.access_time_rounded,
              color: AppColors.white,
              size: 22,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n.eta,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.white.withValues(alpha: 0.9),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  eta != null
                      ? _formatEta(context, eta!)
                      : context.l10n.calculating,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.white,
                    fontSize: 20,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
