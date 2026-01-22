import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:image/image.dart' as img;
import 'package:image_picker/image_picker.dart';

import '../../../../core/widgets/app_image.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../domain/entities/restaurant.dart';
import '../bloc/restaurants_bloc.dart';
import '../bloc/restaurants_event.dart';
import '../bloc/restaurants_state.dart';
import '../../../../core/theme/color_schemes.dart';

class RestaurantFormPage extends StatefulWidget {
  final Restaurant? restaurant;

  const RestaurantFormPage({super.key, this.restaurant});

  @override
  State<RestaurantFormPage> createState() => _RestaurantFormPageState();
}

class _RestaurantFormPageState extends State<RestaurantFormPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _addressController;
  late TextEditingController _phoneController;
  late TextEditingController _cuisineController;
  late TextEditingController _imageController;
  final _picker = ImagePicker();

  bool get isEditing => widget.restaurant != null;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(
      text: widget.restaurant?.name ?? '',
    );
    _addressController = TextEditingController(
      text: widget.restaurant?.address ?? '',
    );
    _phoneController = TextEditingController(
      text: widget.restaurant?.phone ?? '',
    );
    _cuisineController = TextEditingController(
      text: widget.restaurant?.cuisineType ?? '',
    );
    _imageController = TextEditingController(
      text: widget.restaurant?.imageUrl ?? '',
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _addressController.dispose();
    _phoneController.dispose();
    _cuisineController.dispose();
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

      final restaurant = Restaurant(
        id: widget.restaurant?.id ?? '',
        name: _nameController.text,
        address: _addressController.text,
        phone: _phoneController.text,
        cuisineType: _cuisineController.text,
        imageUrl: _imageController.text,
        rating:
            widget.restaurant?.rating ??
            0.0, // Keep existing rating or 0.0 for new
        reviewCount:
            widget.restaurant?.reviewCount ?? 0, // Keep existing review count
        createdAt: widget.restaurant?.createdAt ?? DateTime.now(),
      );

      if (isEditing) {
        context.read<RestaurantsBloc>().add(RestaurantUpdated(restaurant));
      } else {
        context.read<RestaurantsBloc>().add(RestaurantAdded(restaurant));
      }
    }
  }

  Widget _buildImagePreview() {
    final imageUrl = _imageController.text;
    if (imageUrl.isEmpty) {
      return Container(
        height: 200,
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.grey[200],
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Icon(Icons.add_a_photo, size: 48, color: AppColors.grey),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Stack(
        alignment: Alignment.topRight,
        children: [
          AppImage(
            imageUrl: imageUrl,
            height: 200,
            width: double.infinity,
            errorWidget: const Icon(Icons.error),
          ),
          IconButton(
            onPressed: () => setState(() => _imageController.clear()),
            icon: const CircleAvatar(
              backgroundColor: AppColors.white,
              radius: 12,
              child: Icon(Icons.close, size: 16, color: AppColors.black),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<RestaurantsBloc, RestaurantsState>(
      listener: (context, state) {
        if (state is RestaurantsOperationSuccess) {
          context.pop();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(isEditing ? 'Edit Restaurant' : 'Add Restaurant'),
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
                  decoration: const InputDecoration(labelText: 'Name'),
                  validator: (value) => (value == null || value.isEmpty)
                      ? 'Please enter a name'
                      : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _addressController,
                  decoration: const InputDecoration(labelText: 'Address'),
                  validator: (value) => (value == null || value.isEmpty)
                      ? 'Please enter an address'
                      : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _phoneController,
                  decoration: const InputDecoration(labelText: 'Phone'),
                  validator: (value) => (value == null || value.isEmpty)
                      ? 'Please enter a phone'
                      : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _cuisineController,
                  decoration: const InputDecoration(labelText: 'Cuisine Type'),
                  validator: (value) => (value == null || value.isEmpty)
                      ? 'Please enter cuisine type'
                      : null,
                ),
                if (isEditing) ...[
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.grey[100],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.info_outline, color: AppColors.grey),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Rating',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${widget.restaurant!.rating.toStringAsFixed(1)} ★ (${widget.restaurant!.reviewCount} reviews)',
                                style: TextStyle(
                                  color: AppColors.grey[700],
                                  fontSize: 13,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Rating is automatically calculated from customer reviews',
                                style: TextStyle(
                                  color: AppColors.grey[600],
                                  fontSize: 12,
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 32),
                BlocBuilder<RestaurantsBloc, RestaurantsState>(
                  builder: (context, state) {
                    final isLoading = state is RestaurantsLoading;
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
                          : Text(isEditing ? 'Save Changes' : 'Add Restaurant'),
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
}
