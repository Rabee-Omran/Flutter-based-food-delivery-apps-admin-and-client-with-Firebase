// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:latlong2/latlong.dart';

import '../../../../core/l10n/l10n_extension.dart';
import '../../../../core/theme/color_schemes.dart';
import '../../domain/entities/payment_method.dart';
import '../bloc/cart_bloc.dart';
import '../bloc/cart_event.dart';
import '../bloc/cart_state.dart';
import 'location_picker.dart';

class CheckoutForm extends StatefulWidget {
  const CheckoutForm({super.key});

  @override
  State<CheckoutForm> createState() => _CheckoutFormState();
}

class _CheckoutFormState extends State<CheckoutForm> {
  late TextEditingController _addressController;
  String? _locationError;

  @override
  void initState() {
    super.initState();
    final state = context.read<CartBloc>().state;
    final initialAddress = (state is CartLoaded && state.address != null)
        ? state.address!
        : '';
    _addressController = TextEditingController(text: initialAddress);
  }

  @override
  void dispose() {
    _addressController.dispose();
    super.dispose();
  }

  bool _validateLocation(CartLoaded state) {
    if (state.userLat == null || state.userLng == null) {
      setState(() {
        _locationError = context.l10n.locationRequired;
      });
      return false;
    }
    setState(() {
      _locationError = null;
    });
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CartBloc, CartState>(
      listener: (context, state) {
        if (state is CartLoaded &&
            state.address != null &&
            _addressController.text.isEmpty) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            _addressController.text = state.address!;
          });
        }
      },
      builder: (context, state) {
        if (state is! CartLoaded) return const SizedBox.shrink();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.l10n.deliveryAddress,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _addressController,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return context.l10n.addressRequired;
                }
                return null;
              },
              decoration: InputDecoration(
                hintText: context.l10n.address,
                filled: true,
                fillColor: Theme.of(context).brightness == Brightness.dark
                    ? const Color(0xFF2C2C2C)
                    : AppColors.surface,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColors.primary),
                ),
                prefixIcon: const Icon(
                  Icons.location_on_outlined,
                  color: AppColors.primary,
                ),
                contentPadding: const EdgeInsets.all(16),
              ),
              maxLines: 3,
              onChanged: (value) {
                context.read<CartBloc>().add(CheckoutAddressChanged(value));
              },
            ),
            const SizedBox(height: 16),
            FormField<bool>(
              initialValue: state.userLat != null && state.userLng != null,
              validator: (value) {
                if (!_validateLocation(state)) {
                  return _locationError;
                }
                return null;
              },
              builder: (formFieldState) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    OutlinedButton.icon(
                      onPressed: () async {
                        final currentState = context.read<CartBloc>().state;
                        LatLng? initialLocation;
                        if (currentState is CartLoaded &&
                            currentState.userLat != null &&
                            currentState.userLng != null) {
                          initialLocation = LatLng(
                            currentState.userLat!,
                            currentState.userLng!,
                          );
                        }

                        await Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (ctx) => LocationPicker(
                              initialLocation: initialLocation,
                              onLocationSelected: (location) {
                                final state = context.read<CartBloc>().state;
                                if (state is CartLoaded) {
                                  context.read<CartBloc>().add(
                                    CheckoutLocationChanged(
                                      lat: location.latitude,
                                      lng: location.longitude,
                                    ),
                                  );
                                  setState(() {
                                    _locationError = null;
                                  });
                                  formFieldState.didChange(true);
                                }
                              },
                            ),
                          ),
                        );
                      },
                      icon: const Icon(Icons.map),
                      label: Text(
                        state.userLat != null && state.userLng != null
                            ? context.l10n.locationSelected
                            : context.l10n.selectLocationOnMap,
                      ),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.all(16),
                        side: BorderSide(
                          color: formFieldState.hasError
                              ? AppColors.error
                              : (state.userLat != null && state.userLng != null
                                    ? AppColors.success
                                    : AppColors.primary),
                        ),
                      ),
                    ),
                    if (formFieldState.hasError &&
                        formFieldState.errorText != null)
                      Padding(
                        padding: const EdgeInsets.only(left: 16, top: 8),
                        child: Text(
                          formFieldState.errorText!,
                          style: const TextStyle(
                            color: AppColors.error,
                            fontSize: 12,
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
            const SizedBox(height: 24),
            Text(
              context.l10n.paymentMethod,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _buildPaymentOption(
              context,
              value: PaymentMethod.cash,
              groupValue: state.paymentMethod,
              title: context.l10n.cashOnDelivery,
              icon: Icons.money,
            ),
            const SizedBox(height: 12),
            _buildPaymentOption(
              context,
              value: PaymentMethod.card,
              groupValue: state.paymentMethod,
              title: context.l10n.creditCard,
              icon: Icons.credit_card,
            ),
            const SizedBox(height: 12),
            _buildPaymentOption(
              context,
              value: PaymentMethod.paypal,
              groupValue: state.paymentMethod,
              title: context.l10n.paypal,
              icon: Icons.payment,
            ),
          ],
        );
      },
    );
  }

  Widget _buildPaymentOption(
    BuildContext context, {
    required PaymentMethod value,
    required PaymentMethod groupValue,
    required String title,
    required IconData icon,
  }) {
    final isSelected = value == groupValue;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isSelected
              ? AppColors.primary
              : (isDark
                  ? AppColors.grey[800]!
                  : AppColors.textSecondary.withValues(alpha: 0.1)),
          width: isSelected ? 2 : 1,
        ),
        boxShadow: [
          if (isSelected)
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
        ],
      ),
      child: RadioListTile<PaymentMethod>(
        value: value,
        groupValue: groupValue,
        activeColor: AppColors.primary,
        title: Text(
          title,
          style: TextStyle(
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            color: isSelected
                ? AppColors.primary
                : Theme.of(context).textTheme.bodyLarge?.color,
          ),
        ),
        secondary: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: isSelected
                ? AppColors.primary.withValues(alpha: 0.1)
                : AppColors.transparent,
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            color: isSelected
                ? AppColors.primary
                : Theme.of(context).textTheme.bodySmall?.color,
          ),
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        onChanged: (newValue) {
          if (newValue != null) {
            context.read<CartBloc>().add(
              CheckoutPaymentMethodChanged(newValue),
            );
          }
        },
      ),
    );
  }
}
