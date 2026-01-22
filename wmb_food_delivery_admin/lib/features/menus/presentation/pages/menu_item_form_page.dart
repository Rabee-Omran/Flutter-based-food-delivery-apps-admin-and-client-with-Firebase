import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image/image.dart' as img;
import 'package:image_picker/image_picker.dart';

import '../../../../core/theme/color_schemes.dart';
import '../../../../core/utils/currency_helper.dart';
import '../../../../core/widgets/app_image.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../domain/entities/menu_item.dart';
import '../../domain/entities/variant.dart';
import '../bloc/menus_bloc.dart';
import '../bloc/menus_event.dart';
import '../bloc/menus_state.dart';
import '../widgets/variants_section.dart';

class MenuItemFormPage extends StatefulWidget {
  final String restaurantId;
  final MenuItem? menuItem;

  const MenuItemFormPage({
    super.key,
    required this.restaurantId,
    this.menuItem,
  });

  @override
  State<MenuItemFormPage> createState() => _MenuItemFormPageState();
}

class _MenuItemFormPageState extends State<MenuItemFormPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _descriptionController;
  late TextEditingController _priceController;
  late TextEditingController _imageController;
  late bool _isAvailable;
  final _picker = ImagePicker();
  late List<Variant> _variants;
  final Map<int, GlobalKey<FormState>> _variantFormKeys = {};
  final Map<String, GlobalKey<FormState>> _optionFormKeys = {};

  bool get isEditing => widget.menuItem != null;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(
      text: widget.menuItem?.itemName ?? '',
    );
    _descriptionController = TextEditingController(
      text: widget.menuItem?.description ?? '',
    );
    _priceController = TextEditingController(
      text: widget.menuItem?.price.toString() ?? '',
    );
    _imageController = TextEditingController(
      text: widget.menuItem?.imageUrl ?? '',
    );
    _isAvailable = widget.menuItem?.isAvailable ?? true;
    _variants = List<Variant>.from(widget.menuItem?.variants ?? []);

    // Initialize form keys for existing variants
    for (int i = 0; i < _variants.length; i++) {
      _variantFormKeys[i] = GlobalKey<FormState>();
      for (int j = 0; j < _variants[i].options.length; j++) {
        _optionFormKeys['${i}_$j'] = GlobalKey<FormState>();
      }
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _imageController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final XFile? imageFile = await _picker.pickImage(
      source: ImageSource.gallery,
    );

    if (imageFile != null) {
      final bytes = await imageFile.readAsBytes();

      img.Image? decodedImage = img.decodeImage(bytes);
      if (decodedImage != null) {
        img.Image resizedImage = img.copyResize(
          decodedImage,
          width: decodedImage.width > decodedImage.height ? 800 : null,
          height: decodedImage.height >= decodedImage.width ? 800 : null,
        );

        final resizedBytes = Uint8List.fromList(
          img.encodeJpg(resizedImage, quality: 85),
        );
        final base64String = base64Encode(resizedBytes);

        setState(() {
          _imageController.text = base64String;
        });
      }
    }
  }

  void _submit() {
    // Validate all variant forms
    bool allVariantsValid = true;
    for (var entry in _variantFormKeys.entries) {
      final formState = _variantFormKeys[entry.key]?.currentState;
      if (formState != null && !formState.validate()) {
        allVariantsValid = false;
      }
    }

    // Validate all option forms
    bool allOptionsValid = true;
    for (var entry in _optionFormKeys.entries) {
      final formState = _optionFormKeys[entry.key]?.currentState;
      if (formState != null && !formState.validate()) {
        allOptionsValid = false;
      }
    }

    if (!allVariantsValid || !allOptionsValid) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fix all validation errors in variants'),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    if (_formKey.currentState!.validate()) {
      // Validate image
      if (_imageController.text.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please select an image'),
            backgroundColor: AppColors.error,
          ),
        );
        return;
      }

      // Validate that all variants have at least one option
      for (int i = 0; i < _variants.length; i++) {
        final variant = _variants[i];
        if (variant.name.trim().isNotEmpty && variant.options.isEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Variant "${variant.name}" must have at least one option',
              ),
              backgroundColor: AppColors.error,
            ),
          );
          return;
        }
      }

      // Filter out empty variants and empty options
      final cleanedVariants = _variants
          .where(
            (variant) =>
                variant.name.trim().isNotEmpty && variant.options.isNotEmpty,
          )
          .map((variant) {
            final cleanedOptions = variant.options
                .where((option) => option.name.trim().isNotEmpty)
                .toList();
            if (cleanedOptions.isEmpty) {
              return null;
            }
            return Variant(name: variant.name.trim(), options: cleanedOptions);
          })
          .where((variant) => variant != null && variant.options.isNotEmpty)
          .cast<Variant>()
          .toList();

      final item = MenuItem(
        id: widget.menuItem?.id ?? '',
        restaurantId: widget.restaurantId,
        itemName: _nameController.text,
        description: _descriptionController.text,
        price: double.parse(_priceController.text),
        imageUrl: _imageController.text,
        isAvailable: _isAvailable,
        createdAt: widget.menuItem?.createdAt ?? DateTime.now(),
        variants: cleanedVariants,
      );

      if (isEditing) {
        context.read<MenusBloc>().add(MenuItemUpdated(item));
      } else {
        context.read<MenusBloc>().add(MenuItemAdded(item));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<MenusBloc, MenusState>(
      listener: (context, state) {
        if (state is MenusOperationSuccess) {
          Navigator.pop(context, true); // Return true to indicate success
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(isEditing ? 'Edit Menu Item' : 'Add Menu Item'),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                GestureDetector(onTap: _pickImage, child: _buildImagePreview()),
                const SizedBox(height: 8),
                TextButton.icon(
                  onPressed: _pickImage,
                  icon: const Icon(Icons.photo_library),
                  label: const Text('Change Image'),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(labelText: 'Item Name'),
                  validator: (value) => (value == null || value.isEmpty)
                      ? 'Please enter name'
                      : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _descriptionController,
                  decoration: const InputDecoration(labelText: 'Description'),
                  maxLines: 3,
                  validator: (value) => (value == null || value.isEmpty)
                      ? 'Please enter description'
                      : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _priceController,
                  decoration: InputDecoration(
                    labelText: 'Price (${getCurrency(context)})',
                  ),
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter price';
                    }
                    if (double.tryParse(value) == null) return 'Invalid price';
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                SwitchListTile(
                  title: const Text('Available'),
                  value: _isAvailable,
                  onChanged: (value) => setState(() => _isAvailable = value),
                ),
                const SizedBox(height: 24),
                VariantsSection(
                  variants: _variants,
                  onVariantsChanged: (newVariants) {
                    setState(() {
                      _variants = newVariants;
                    });
                  },
                  variantFormKeys: _variantFormKeys,
                  optionFormKeys: _optionFormKeys,
                ),
                const SizedBox(height: 32),
                BlocBuilder<MenusBloc, MenusState>(
                  builder: (context, state) {
                    final isLoading = state is MenusLoading;
                    return ElevatedButton(
                      onPressed: isLoading ? null : _submit,
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size.fromHeight(56),
                      ),
                      child: isLoading
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: LoadingWidget(),
                            )
                          : Text(isEditing ? 'Save Changes' : 'Add Item'),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildImagePreview() {
    final imageUrl = _imageController.text;
    if (imageUrl.isEmpty) {
      return Container(
        height: 150,
        decoration: BoxDecoration(
          color: AppColors.grey[200],
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Icon(Icons.add_a_photo, size: 48, color: AppColors.grey),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: AppImage(imageUrl: imageUrl, height: 150, width: double.infinity),
    );
  }
}
