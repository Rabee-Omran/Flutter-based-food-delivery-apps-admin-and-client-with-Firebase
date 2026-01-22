import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/bloc/locale/locale_bloc.dart';
import '../../../../core/l10n/l10n_extension.dart';
import '../../../../core/router/routes.dart';
import '../../../../core/theme/bloc/theme_bloc.dart';
import '../../../../core/theme/bloc/theme_event.dart';
import '../../../../core/theme/bloc/theme_state.dart';
import '../../../../core/theme/color_schemes.dart';
import '../../../../core/utils/snackbar_utils.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../../auth/domain/entities/user_entity.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_event.dart';
import '../../../auth/presentation/bloc/auth_state.dart';
import '../bloc/profile_bloc.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _phoneController;
  late TextEditingController _addressController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _phoneController = TextEditingController();
    _addressController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  void _setupControllers(UserEntity user) {
    if (_nameController.text.isEmpty) _nameController.text = user.name;
    if (_phoneController.text.isEmpty) _phoneController.text = user.phone;
    if (_addressController.text.isEmpty) {
      _addressController.text = user.address;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          context.l10n.profile,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      body: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, authState) {
          if (authState is AuthAuthenticated) {
            _setupControllers(authState.user);
            return MultiBlocListener(
              listeners: [
                BlocListener<ProfileBloc, ProfileState>(
                  listener: (context, state) {
                    if (state is ProfileUpdated) {
                      SnackBarUtils.showSuccess(
                        context,
                        context.l10n.profileUpdated,
                      );
                      context.read<AuthBloc>().add(const AuthCheckRequested());
                    } else if (state is ProfileError) {
                      SnackBarUtils.showError(
                        context,
                        context.translateError(state.message),
                      );
                    }
                  },
                ),
                BlocListener<AuthBloc, AuthState>(
                  listener: (context, state) {
                    if (state is AuthUnauthenticated) {
                      // Clear navigation stack and go to login
                      context.go(Routes.login);
                    }
                  },
                ),
              ],
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 12),
                      Text(
                        authState.user.username,
                        style: Theme.of(context).textTheme.titleLarge!.copyWith(
                          color: AppColors.primary,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        authState.user.email,
                        style: Theme.of(context).textTheme.bodyMedium,
                        textAlign: TextAlign.center,
                      ),
                      const Divider(height: 48, color: AppColors.divider),
                      CustomTextField(
                        controller: _nameController,
                        labelText: context.l10n.fullName,
                        prefixIcon: const Icon(Icons.person_outline),
                      ),
                      const SizedBox(height: 16),
                      CustomTextField(
                        controller: _phoneController,
                        labelText: context.l10n.phone,
                        prefixIcon: const Icon(Icons.phone_outlined),
                      ),
                      const SizedBox(height: 16),
                      CustomTextField(
                        controller: _addressController,
                        labelText: context.l10n.address,
                        prefixIcon: const Icon(Icons.location_on_outlined),
                      ),
                      const SizedBox(height: 24),
                      BlocBuilder<ProfileBloc, ProfileState>(
                        builder: (context, profileState) {
                          final isLoading = profileState is ProfileLoading;
                          return ElevatedButton(
                            onPressed: isLoading
                                ? null
                                : () {
                                    if (_formKey.currentState!.validate()) {
                                      context.read<ProfileBloc>().add(
                                        ProfileUpdateRequested(
                                          name: _nameController.text.trim(),
                                          phone: _phoneController.text.trim(),
                                          address: _addressController.text
                                              .trim(),
                                        ),
                                      );
                                    }
                                  },
                            child: isLoading
                                ? const SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: LoadingWidget(),
                                  )
                                : Text(context.l10n.saveChanges),
                          );
                        },
                      ),
                      const Divider(height: 48, color: AppColors.divider),
                      Text(
                        context.l10n.settings,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 16),
                      ListTile(
                        leading: const Icon(Icons.language),
                        title: Text(context.l10n.changeLanguage),
                        trailing: BlocBuilder<LocaleBloc, LocaleState>(
                          builder: (context, localeState) {
                            return Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.primary.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: AppColors.primary.withValues(
                                    alpha: 0.2,
                                  ),
                                  width: 1,
                                ),
                              ),
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  value: localeState.locale.languageCode,
                                  isDense: true,
                                  icon: const Icon(
                                    Icons.keyboard_arrow_down_rounded,
                                    color: AppColors.primary,
                                    size: 20,
                                  ),
                                  style: Theme.of(context).textTheme.bodyMedium
                                      ?.copyWith(
                                        color: AppColors.primary,
                                        fontWeight: FontWeight.bold,
                                      ),
                                  items: const [
                                    DropdownMenuItem(
                                      value: 'en',
                                      child: Text('English'),
                                    ),
                                    DropdownMenuItem(
                                      value: 'ar',
                                      child: Text('العربية'),
                                    ),
                                  ],
                                  onChanged: (lang) {
                                    if (lang != null) {
                                      context.read<LocaleBloc>().add(
                                        LocaleChanged(Locale(lang)),
                                      );
                                    }
                                  },
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      BlocBuilder<ThemeBloc, ThemeState>(
                        builder: (context, themeState) {
                          return SwitchListTile(
                            secondary: Icon(
                              themeState.isDarkMode
                                  ? Icons.dark_mode
                                  : Icons.light_mode,
                            ),
                            title: Text(context.l10n.appearance),
                            subtitle: Text(
                              themeState.isDarkMode
                                  ? context.l10n.darkMode
                                  : context.l10n.lightMode,
                            ),
                            value: themeState.isDarkMode,
                            onChanged: (value) {
                              context.read<ThemeBloc>().add(
                                ThemeChanged(value),
                              );
                            },
                          );
                        },
                      ),
                      const Divider(height: 24, color: AppColors.divider),
                      ListTile(
                        leading: const Icon(
                          Icons.logout_rounded,
                          color: AppColors.red,
                        ),
                        title: Text(
                          context.l10n.logout,
                          style: const TextStyle(
                            color: AppColors.red,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        onTap: () => _showLogoutConfirmation(context),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }
          return const Center(child: LoadingWidget());
        },
      ),
    );
  }

  void _showLogoutConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(context.l10n.logoutConfirmation),
        content: Text(context.l10n.logoutMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(context.l10n.cancel),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              context.read<AuthBloc>().add(const LogoutRequested());
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.red,
              foregroundColor: AppColors.white,
            ),
            child: Text(context.l10n.logout),
          ),
        ],
      ),
    );
  }
}
