import 'dart:async';

import 'package:flutter/material.dart';
import 'package:carelink/l10n/app_localizations.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/asset_paths.dart';
import '../../../core/routes/route_names.dart';
import '../../auth/services/auth_service.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    _navigateToNextScreen();
  }

  Future<void> _navigateToNextScreen() async {
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    // If a user is already signed in, skip onboarding and login
    final isSignedIn = AuthService.currentUser != null;

    Navigator.pushReplacementNamed(
      context,
      isSignedIn ? RouteNames.journeySelection : RouteNames.onboarding,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSizes.screenHorizontalPadding,
          ),
          child: Column(
            children: [
              const Spacer(),

              Image.asset(
                AssetPaths.careLinkLogo,
                width: 110,
                height: 110,
                fit: BoxFit.contain,
              ),

              const SizedBox(height: AppSizes.lg),

              Text(
                'CareLink',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.displayMedium
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),

              const SizedBox(height: AppSizes.sm),

              Text(
                l10n.splashTagline,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge
                    ?.copyWith(color: AppColors.textSecondary),
              ),

              const SizedBox(height: AppSizes.xxxl),

              Expanded(
                flex: 3,
                child: Image.asset(
                  AssetPaths.splashFamily,
                  fit: BoxFit.contain,
                ),
              ),

              const SizedBox(height: AppSizes.xl),

              Text(
                l10n.splashDescription,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),

              const SizedBox(height: AppSizes.xxxl),
            ],
          ),
        ),
      ),
    );
  }
}
