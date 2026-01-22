// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/l10n/l10n_extension.dart';
import '../../../../core/theme/color_schemes.dart';
import '../../../../core/utils/currency_helper.dart';
import '../../../../core/utils/snackbar_utils.dart';
import '../../../../core/widgets/app_image.dart';
import '../../../../features/cart/domain/entities/cart_item_entity.dart';
import '../../../../features/cart/presentation/bloc/cart_bloc.dart';
import '../../../../features/cart/presentation/bloc/cart_event.dart';
import '../../domain/entities/menu_item_entity.dart';
import 'variant_selection_dialog.dart';

class MenuItemCard extends StatelessWidget {
  final MenuItemEntity item;
  final String? restaurantName;

  const MenuItemCard({super.key, required this.item, this.restaurantName});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark
              ? AppColors.grey[800]!
              : AppColors.textSecondary.withValues(alpha: 0.1),
        ),
        boxShadow: [
          BoxShadow(
            color: isDark
                ? AppColors.black.withValues(alpha: 0.3)
                : AppColors.textPrimary.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (item.imageUrl.isNotEmpty)
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Stack(
                  children: [
                    AppImage(
                      imageUrl: item.imageUrl,
                      height: 94,
                      width: 94,
                      fit: BoxFit.cover,
                      borderRadius: BorderRadius.circular(12),
                      errorWidget: Container(
                        height: 94,
                        width: 94,
                        decoration: BoxDecoration(
                          color: isDark
                              ? AppColors.grey[800]
                              : AppColors.background,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          Icons.fastfood,
                          color: isDark
                              ? AppColors.grey[600]
                              : AppColors.textHint,
                          size: 30,
                        ),
                      ),
                    ),
                    if (!item.isAvailable)
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            color: Theme.of(
                              context,
                            ).cardColor.withValues(alpha: 0.6),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Center(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                l10n.soldOut,
                                style: const TextStyle(
                                  color: AppColors.white,
                                  fontSize: 8,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.itemName,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Expanded(
                      child: Text(
                        item.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(
                          context,
                        ).textTheme.bodySmall?.copyWith(height: 1.3),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${item.price.toStringAsFixed(2)} ${getCurrency(context)}',
                              style: Theme.of(context).textTheme.titleMedium
                                  ?.copyWith(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.w800,
                                  ),
                            ),
                          ],
                        ),
                        if (item.isAvailable)
                          InkWell(
                            onTap: () async {
                              if (item.variants.isNotEmpty) {
                                final selectedVariants =
                                    await showDialog<List<SelectedVariant>>(
                                      context: context,
                                      builder: (context) =>
                                          VariantSelectionDialog(
                                            variants: item.variants,
                                            itemName: item.itemName,
                                          ),
                                    );
                                if (selectedVariants != null) {
                                  context.read<CartBloc>().add(
                                    CartItemAdded(
                                      CartItemEntity(
                                        menuId: item.id,
                                        restaurantId: item.restaurantId,
                                        name: item.itemName,
                                        imageUrl: item.imageUrl,
                                        price: item.price,
                                        quantity: 1,
                                        selectedVariants: selectedVariants,
                                      ),
                                      restaurantName: restaurantName,
                                    ),
                                  );
                                  SnackBarUtils.showSuccess(
                                    context,
                                    l10n.addedToCart(item.itemName),
                                  );
                                }
                              } else {
                                context.read<CartBloc>().add(
                                  CartItemAdded(
                                    CartItemEntity(
                                      menuId: item.id,
                                      restaurantId: item.restaurantId,
                                      name: item.itemName,
                                      imageUrl: item.imageUrl,
                                      price: item.price,
                                      quantity: 1,
                                    ),
                                    restaurantName: restaurantName,
                                  ),
                                );
                                SnackBarUtils.showSuccess(
                                  context,
                                  l10n.addedToCart(item.itemName),
                                );
                              }
                            },
                            borderRadius: BorderRadius.circular(20),
                            child: Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: AppColors.primary.withValues(alpha: 0.1),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.add_rounded,
                                color: AppColors.primary,
                                size: 20,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
