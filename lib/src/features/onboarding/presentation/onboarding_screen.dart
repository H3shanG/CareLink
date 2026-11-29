import 'package:flutter/material.dart';
import 'package:carelink/l10n/app_localizations.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/asset_paths.dart';
import '../../../core/routes/route_names.dart';
import '../../../core/widgets/primary_button.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();

  int _currentPage = 0;

  List<OnboardingItem> _localizedPages(AppLocalizations l10n) => [
    OnboardingItem(
      title: l10n.onboardingCareTitle,
      description: l10n.onboardingCareDescription,
      image: AssetPaths.onboardingOne,
    ),
    OnboardingItem(
      title: l10n.onboardingProvidersTitle,
      description: l10n.onboardingProvidersDescription,
      image: AssetPaths.onboardingTwo,
    ),
    OnboardingItem(
      title: l10n.onboardingFamilyTitle,
      description:
          l10n.onboardingFamilyDescription,
      image: AssetPaths.onboardingThree,
    ),
  ];

  void _nextPage() {
    if (_currentPage == 2) {
      _goToLogin();
      return;
    }

    _pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _goToLogin() {
    Navigator.pushReplacementNamed(context, RouteNames.login);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final pages = _localizedPages(l10n);
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSizes.screenHorizontalPadding,
            AppSizes.lg,
            AppSizes.screenHorizontalPadding,
            AppSizes.xl,
          ),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: _goToLogin,
                  child: Text(l10n.skip),
                ),
              ),

              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: pages.length,
                  onPageChanged: (index) {
                    setState(() {
                      _currentPage = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    return _buildPage(context, pages[index]);
                  },
                ),
              ),

              const SizedBox(height: AppSizes.lg),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  pages.length,
                  (index) => _buildIndicator(index),
                ),
              ),

              const SizedBox(height: AppSizes.xxl),

              PrimaryButton(
                text: _currentPage == pages.length - 1
                    ? l10n.getStarted
                    : l10n.next,
                onPressed: _nextPage,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPage(BuildContext context, OnboardingItem item) {
    return Column(
      children: [
        const SizedBox(height: AppSizes.xl),

        Text(
          item.title,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineLarge
              ?.copyWith(fontWeight: FontWeight.w700),
        ),

        const SizedBox(height: AppSizes.md),

        Text(
          item.description,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyMedium,
        ),

        const SizedBox(height: AppSizes.xxxl),

        Expanded(child: Image.asset(item.image, fit: BoxFit.contain)),
      ],
    );
  }

  Widget _buildIndicator(int index) {
    final bool isSelected = index == _currentPage;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: isSelected ? 18 : 8,
      height: 8,
      decoration: BoxDecoration(
        color: isSelected ? AppColors.primary : AppColors.border,
        borderRadius: BorderRadius.circular(100),
      ),
    );
  }
}

class OnboardingItem {
  final String title;
  final String description;
  final String image;

  const OnboardingItem({
    required this.title,
    required this.description,
    required this.image,
  });
}
