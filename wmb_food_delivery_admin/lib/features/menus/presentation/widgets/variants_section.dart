import 'package:flutter/material.dart';
import '../../../../core/theme/color_schemes.dart';
import '../../domain/entities/variant.dart';

class VariantsSection extends StatefulWidget {
  final List<Variant> variants;
  final ValueChanged<List<Variant>> onVariantsChanged;
  final Map<int, GlobalKey<FormState>> variantFormKeys;
  final Map<String, GlobalKey<FormState>> optionFormKeys;

  const VariantsSection({
    super.key,
    required this.variants,
    required this.onVariantsChanged,
    required this.variantFormKeys,
    required this.optionFormKeys,
  });

  @override
  State<VariantsSection> createState() => _VariantsSectionState();
}

class _VariantsSectionState extends State<VariantsSection> {
  List<Variant> get _variants => widget.variants;
  Map<int, GlobalKey<FormState>> get _variantFormKeys => widget.variantFormKeys;
  Map<String, GlobalKey<FormState>> get _optionFormKeys =>
      widget.optionFormKeys;

  void _updateVariants(List<Variant> newVariants) {
    widget.onVariantsChanged(newVariants);
  }

  void _addVariant() {
    final newVariants = List<Variant>.from(_variants);
    final newIndex = newVariants.length;
    // Automatically add one option when creating a variant
    newVariants.add(
      const Variant(
        name: '',
        options: [VariantOption(name: '')],
      ),
    );
    _variantFormKeys[newIndex] = GlobalKey<FormState>();
    // Create form key for the first option
    _optionFormKeys['${newIndex}_0'] = GlobalKey<FormState>();
    _updateVariants(newVariants);
  }

  void _removeVariant(int index) {
    final newVariants = List<Variant>.from(_variants);

    // Remove variant form key
    _variantFormKeys.remove(index);

    // Remove all option form keys for this variant
    _optionFormKeys.removeWhere((key, _) => key.startsWith('${index}_'));

    // Reindex remaining variant form keys
    final keysToUpdate = <int, GlobalKey<FormState>>{};
    _variantFormKeys.forEach((key, value) {
      if (key > index) {
        keysToUpdate[key - 1] = value;
      } else if (key < index) {
        keysToUpdate[key] = value;
      }
    });
    _variantFormKeys.clear();
    _variantFormKeys.addAll(keysToUpdate);

    // Reindex option form keys
    final optionKeysToUpdate = <String, GlobalKey<FormState>>{};
    _optionFormKeys.forEach((key, value) {
      final parts = key.split('_');
      if (parts.length == 2) {
        final variantIdx = int.parse(parts[0]);
        final optionIdx = parts[1];
        if (variantIdx > index) {
          optionKeysToUpdate['${variantIdx - 1}_$optionIdx'] = value;
        } else if (variantIdx < index) {
          optionKeysToUpdate[key] = value;
        }
      }
    });
    _optionFormKeys.clear();
    _optionFormKeys.addAll(optionKeysToUpdate);

    newVariants.removeAt(index);
    _updateVariants(newVariants);
  }

  void _addOption(int variantIndex) {
    final newVariants = List<Variant>.from(_variants);
    final variant = newVariants[variantIndex];
    final updatedOptions = List<VariantOption>.from(variant.options);
    updatedOptions.add(const VariantOption(name: ''));
    newVariants[variantIndex] = Variant(
      name: variant.name,
      options: updatedOptions,
    );

    // Create form key for new option
    final newOptionIndex = updatedOptions.length - 1;
    final optionKey = '${variantIndex}_$newOptionIndex';
    _optionFormKeys[optionKey] = GlobalKey<FormState>();
    _updateVariants(newVariants);
  }

  void _removeOption(int variantIndex, int optionIndex) {
    final variant = _variants[variantIndex];

    // Prevent removing the last option
    if (variant.options.length <= 1) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('A variant must have at least one option'),
          backgroundColor: AppColors.error,
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    final newVariants = List<Variant>.from(_variants);

    // Remove option form key
    final optionKey = '${variantIndex}_$optionIndex';
    _optionFormKeys.remove(optionKey);

    // Reindex remaining option form keys for this variant
    final optionKeysToUpdate = <String, GlobalKey<FormState>>{};
    _optionFormKeys.forEach((key, value) {
      final parts = key.split('_');
      if (parts.length == 2) {
        final variantIdx = int.parse(parts[0]);
        final optIdx = int.parse(parts[1]);
        if (variantIdx == variantIndex) {
          if (optIdx > optionIndex) {
            optionKeysToUpdate['${variantIdx}_${optIdx - 1}'] = value;
          } else if (optIdx < optionIndex) {
            optionKeysToUpdate[key] = value;
          }
        } else {
          optionKeysToUpdate[key] = value;
        }
      }
    });
    _optionFormKeys.clear();
    _optionFormKeys.addAll(optionKeysToUpdate);

    final updatedOptions = List<VariantOption>.from(variant.options);
    updatedOptions.removeAt(optionIndex);
    newVariants[variantIndex] = Variant(
      name: variant.name,
      options: updatedOptions,
    );
    _updateVariants(newVariants);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.grey[300]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Row(
                children: [
                  Icon(Icons.tune, color: AppColors.primary),
                  SizedBox(width: 8),
                  Text(
                    'Variants (Optional)',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              IconButton(
                onPressed: _addVariant,
                icon: const Icon(Icons.add, size: 24, color: AppColors.primary),

                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (_variants.isEmpty)
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: AppColors.grey[300]!,
                  style: BorderStyle.solid,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.info_outline,
                    color: AppColors.grey[600],
                    size: 20,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'No variants added. Click "Add Variant" to add options like Size (Small, Medium, Large), Color, etc.',
                      style: TextStyle(
                        color: AppColors.grey[600],
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            )
          else
            ..._variants.asMap().entries.map((entry) {
              final index = entry.key;
              final variant = entry.value;
              return _buildVariantCard(index, variant);
            }),
        ],
      ),
    );
  }

  Widget _buildVariantCard(int index, Variant variant) {
    // Initialize form key if not exists
    if (!_variantFormKeys.containsKey(index)) {
      _variantFormKeys[index] = GlobalKey<FormState>();
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.grey[300]!),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Form(
        key: _variantFormKeys[index],
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.category,
                      color: AppColors.primary,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      initialValue: variant.name,
                      decoration: InputDecoration(
                        labelText: 'Variant Name',
                        hintText: 'e.g., Size, Color, Flavor',
                        border: const OutlineInputBorder(),
                        filled: true,
                        fillColor: AppColors.grey[50],
                      ),
                      validator: (value) {
                        if (variant.options.isNotEmpty &&
                            (value == null || value.trim().isEmpty)) {
                          return 'Variant name is required when options are added';
                        }
                        if ((value != null && value.trim().isNotEmpty) &&
                            variant.options.isEmpty) {
                          return 'At least one option is required';
                        }
                        return null;
                      },
                      onChanged: (value) {
                        final newVariants = List<Variant>.from(_variants);
                        newVariants[index] = Variant(
                          name: value,
                          options: variant.options,
                        );
                        _updateVariants(newVariants);
                        // Trigger validation
                        _variantFormKeys[index]?.currentState?.validate();
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    icon: const Icon(
                      Icons.delete_outline,
                      color: AppColors.error,
                    ),
                    onPressed: () => _removeVariant(index),
                    tooltip: 'Remove variant',
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Icon(Icons.list, size: 18, color: AppColors.grey[700]),
                  const SizedBox(width: 8),
                  const Text(
                    'Options',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
                  ),
                  const Spacer(),
                  Text(
                    '${variant.options.length} option${variant.options.length != 1 ? 's' : ''}',
                    style: TextStyle(color: AppColors.grey[600], fontSize: 12),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              if (variant.options.isEmpty)
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.error.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: AppColors.error.withValues(alpha: 0.3),
                    ),
                  ),
                  child: const Row(
                    children: [
                      Icon(
                        Icons.error_outline,
                        color: AppColors.error,
                        size: 20,
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'At least one option is required for this variant',
                          style: TextStyle(
                            color: AppColors.error,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              else
                ...variant.options.asMap().entries.map((optionEntry) {
                  final optionIndex = optionEntry.key;
                  final option = optionEntry.value;
                  final optionKey = '${index}_$optionIndex';

                  // Initialize form key if not exists
                  if (!_optionFormKeys.containsKey(optionKey)) {
                    _optionFormKeys[optionKey] = GlobalKey<FormState>();
                  }

                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.grey[50],
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: AppColors.grey[200]!),
                    ),
                    child: Form(
                      key: _optionFormKeys[optionKey],
                      child: Row(
                        children: [
                          Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: AppColors.primary.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Center(
                              child: Text(
                                '${optionIndex + 1}',
                                style: const TextStyle(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextFormField(
                              initialValue: option.name,
                              decoration: const InputDecoration(
                                hintText:
                                    'Enter option name (e.g., Small, Medium, Large)',
                                border: OutlineInputBorder(),
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 12,
                                ),
                                filled: true,
                                fillColor: Colors.white,
                              ),
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return 'Option name cannot be empty';
                                }
                                return null;
                              },
                              onChanged: (value) {
                                final newVariants = List<Variant>.from(
                                  _variants,
                                );
                                final updatedOptions = List<VariantOption>.from(
                                  variant.options,
                                );
                                updatedOptions[optionIndex] = VariantOption(
                                  name: value,
                                );
                                newVariants[index] = Variant(
                                  name: variant.name,
                                  options: updatedOptions,
                                );
                                _updateVariants(newVariants);
                                // Trigger validation
                                _optionFormKeys[optionKey]?.currentState
                                    ?.validate();
                              },
                            ),
                          ),
                          const SizedBox(width: 8),
                          IconButton(
                            icon: const Icon(
                              Icons.delete_outline,
                              color: AppColors.error,
                            ),
                            onPressed: () => _removeOption(index, optionIndex),
                            tooltip: 'Remove option',
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: () => _addOption(index),
                icon: const Icon(Icons.add_circle_outline, size: 20),
                label: const Text('Add Option'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  side: const BorderSide(color: AppColors.primary),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
