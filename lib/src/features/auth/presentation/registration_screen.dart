import 'package:flutter/material.dart';
import 'package:carelink/l10n/app_localizations.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/asset_paths.dart';
import '../../../core/routes/route_names.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/primary_button.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/auth_service.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;
  bool _isLoading = false;

    final AuthService _authService = AuthService();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

   Future<void> _register() async {
    final isValid = _formKey.currentState?.validate() ?? false;

    if (!isValid) return;

    setState(() {
      _isLoading = true;
    });

    try {
      await _authService.register(
        name: _nameController.text.trim(),
        email: _emailController.text.trim(),
        phone: _phoneController.text.trim(),
        password: _passwordController.text,
      );

      if (!mounted) return;

      Navigator.pushNamed(context, RouteNames.roleSelection);
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AuthService.messageFromCode(e.code, AppLocalizations.of(context)!))),
      );
    } catch (_) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.authGenericError),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSizes.screenHorizontalPadding,
          ),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 40),

                Center(
                  child: Image.asset(
                    AssetPaths.careLinkLogo,
                    width: 70,
                    height: 70,
                  ),
                ),

                const SizedBox(height: AppSizes.lg),

                Text(
                  l10n.createAccount,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineLarge,
                ),

                const SizedBox(height: AppSizes.sm),

                Text(
                  l10n.joinCareLink,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),

                const SizedBox(height: 32),

                Text(
                  l10n.fullName,
                  style: Theme.of(context).textTheme.labelLarge,
                ),

                const SizedBox(height: AppSizes.sm),

                AppTextField(
                  controller: _nameController,
                  hintText: l10n.enterFullName,
                  prefixIcon: Icons.person_outline_rounded,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return l10n.fullNameRequired;
                    }

                    return null;
                  },
                ),

                const SizedBox(height: AppSizes.lg),

                Text(l10n.email, style: Theme.of(context).textTheme.labelLarge),

                const SizedBox(height: AppSizes.sm),

                AppTextField(
                  controller: _emailController,
                  hintText: l10n.enterEmail,
                  keyboardType: TextInputType.emailAddress,
                  prefixIcon: Icons.email_outlined,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return l10n.emailRequired;
                    }

                    if (!value.contains('@')) {
                      return l10n.invalidEmail;
                    }

                    return null;
                  },
                ),

                const SizedBox(height: AppSizes.lg),

                Text(
                  l10n.phoneNumber,
                  style: Theme.of(context).textTheme.labelLarge,
                ),

                const SizedBox(height: AppSizes.sm),

                AppTextField(
                  controller: _phoneController,
                  hintText: l10n.enterPhone,
                  keyboardType: TextInputType.phone,
                  prefixIcon: Icons.phone_outlined,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return l10n.phoneRequired;
                    }

                    if (value.trim().length < 9) {
                      return l10n.invalidPhone;
                    }

                    return null;
                  },
                ),

                const SizedBox(height: AppSizes.lg),

                Text(l10n.password, style: Theme.of(context).textTheme.labelLarge),

                const SizedBox(height: AppSizes.sm),

                AppTextField(
                  controller: _passwordController,
                  hintText: l10n.createPassword,
                  prefixIcon: Icons.lock_outline_rounded,
                  obscureText: !_isPasswordVisible,
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        _isPasswordVisible = !_isPasswordVisible;
                      });
                    },
                    icon: Icon(
                      _isPasswordVisible
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return l10n.newPasswordRequired;
                    }

                    if (value.length < 6) {
                      return l10n.passwordLength;
                    }

                    return null;
                  },
                ),

                const SizedBox(height: AppSizes.lg),

                Text(
                  l10n.confirmPassword,
                  style: Theme.of(context).textTheme.labelLarge,
                ),

                const SizedBox(height: AppSizes.sm),

                AppTextField(
                  controller: _confirmPasswordController,
                  hintText: l10n.reenterPassword,
                  prefixIcon: Icons.lock_outline_rounded,
                  obscureText: !_isConfirmPasswordVisible,
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
                      });
                    },
                    icon: Icon(
                      _isConfirmPasswordVisible
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return l10n.confirmPasswordRequired;
                    }

                    if (value != _passwordController.text) {
                      return l10n.passwordMismatch;
                    }

                    return null;
                  },
                ),

                const SizedBox(height: AppSizes.xxl),

                PrimaryButton(
                  text: l10n.register,
                  isLoading: _isLoading,
                  onPressed: _register,
                ),

                const SizedBox(height: AppSizes.lg),

                Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      l10n.alreadyAccount,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.maybePop(context);
                      },
                      child: Text(l10n.login),
                    ),
                  ],
                ),

                const SizedBox(height: AppSizes.lg),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
