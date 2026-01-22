import 'package:flutter/material.dart';
import '../../../../core/l10n/l10n_extension.dart';
import '../../../../core/theme/color_schemes.dart';
import '../../domain/entities/variant.dart';
import '../../../cart/domain/entities/cart_item_entity.dart';

class VariantSelectionDialog extends StatefulWidget {
  final List<Variant> variants;
  final String itemName;

  const VariantSelectionDialog({
    super.key,
    required this.variants,
    required this.itemName,
  });

  @override
  State<VariantSelectionDialog> createState() => _VariantSelectionDialogState();
}

class _VariantSelectionDialogState extends State<VariantSelectionDialog> {
  final Map<String, String?> _selectedOptions = {};

  @override
  void initState() {
    super.initState();
    for (final variant in widget.variants) {
      _selectedOptions[variant.name] = null;
    }
  }

  bool get _isValid {
    return _selectedOptions.values.every((option) => option != null);
  }

  List<SelectedVariant> get _selectedVariants {
    return _selectedOptions.entries
        .map(
          (entry) => SelectedVariant(
            variantName: entry.key,
            selectedOption: entry.value!,
          ),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 400, maxHeight: 600),
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.itemName,
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.selectVariants,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 20),
            Flexible(
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: widget.variants.length,
                itemBuilder: (context, index) {
                  final variant = widget.variants[index];
                  return _buildVariantSection(variant, isDark);
                },
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(l10n.cancel),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _isValid
                      ? () => Navigator.of(context).pop(_selectedVariants)
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: AppColors.white,
                  ),
                  child: Text(l10n.confirm),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVariantSection(Variant variant, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            variant.name,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: variant.options.map((option) {
              final isSelected = _selectedOptions[variant.name] == option.name;
              return ChoiceChip(
                label: Text(option.name),
                selected: isSelected,
                onSelected: (selected) {
                  setState(() {
                    _selectedOptions[variant.name] = selected
                        ? option.name
                        : null;
                  });
                },
                selectedColor: AppColors.primary.withValues(alpha: 0.2),
                labelStyle: TextStyle(
                  color: isSelected
                      ? AppColors.primary
                      : (isDark ? AppColors.white : AppColors.textPrimary),
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                ),
                side: BorderSide(
                  color: isSelected
                      ? AppColors.primary
                      : (isDark ? AppColors.grey[700]! : AppColors.grey[300]!),
                  width: isSelected ? 2 : 1,
                ),
                backgroundColor: isDark
                    ? AppColors.grey[800]
                    : AppColors.grey[100],
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
