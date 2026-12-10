import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:islami/core/constants/app_assets.dart';
import 'package:islami/core/constants/app_colors.dart';
import 'package:islami/core/constants/app_routes.dart';
import 'package:islami/core/constants/app_strings.dart';
import 'package:material_ui/material_ui.dart' as material;

import '../../../../core/constants/app_text_style.dart';
import '../../../../core/extensions/context_extension.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final introKey = GlobalKey<IntroductionScreenState>();

  void _onIntroEnd() {
    if (!mounted) return;
    Navigator.of(context).pushReplacementNamed(AppRoutes.home);
  }

  Widget _buildImage(String image) {
    return Image.asset(
      image,
      fit: BoxFit.contain,
      width: context.width * 0.72,
    );
  }

  @override
  Widget build(BuildContext context) {
    const pageDecoration = PageDecoration(
      titleTextStyle: AppTextStyle.bold24Primary,
      bodyTextStyle: AppTextStyle.bold20Primary,
      titlePadding: EdgeInsets.only(top: 16, bottom: 12),
      bodyPadding: EdgeInsets.symmetric(horizontal: 12),
      pageColor: AppColors.blackColor,
      imagePadding: EdgeInsets.only(top: 8),
      imageFlex: 5,
      bodyFlex: 4,
    );

    return Scaffold(
      backgroundColor: AppColors.blackColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isCompact = constraints.maxWidth < 350;
              final dotSize = isCompact ? 5.0 : 7.0;
              final activeDotWidth = isCompact ? 14.0 : 18.0;
              final logoWidth = math.min(context.width * 0.65, 250.0);

              return Column(
                children: [
                  Image.asset(
                    AppAssets.welcomeLogo,
                    width: logoWidth,
                    height: context.height * 0.14,
                    fit: BoxFit.contain,
                  ),
                  Expanded(
                    child: IntroductionScreen(
                      key: introKey,
                      globalBackgroundColor: AppColors.blackColor,
                      allowImplicitScrolling: true,
                      pages: [
                        PageViewModel(
                          title: AppStrings.onboardingWelcomeToIslamiApp0,
                          body: '',
                          image: _buildImage(AppAssets.welcomeStart),
                          decoration: pageDecoration,
                        ),
                        PageViewModel(
                          title: AppStrings.onboardingWelcomeToIslami1,
                          body: AppStrings.onboardingCommunityWelcome1,
                          image: _buildImage(AppAssets.kabba),
                          decoration: pageDecoration,
                        ),
                        PageViewModel(
                          title: AppStrings.onboardingReadingTheQuran2,
                          body: AppStrings.onboardingReadAndYourLord2,
                          image: _buildImage(AppAssets.welcomeReading),
                          decoration: pageDecoration,
                        ),
                        PageViewModel(
                          title: AppStrings.onboardingBearish3,
                          body: AppStrings.onboardingPraiseTheName3,
                          image: _buildImage(AppAssets.bearish),
                          decoration: pageDecoration,
                        ),
                        PageViewModel(
                          title: AppStrings.onboardingHolyQuranRadio4,
                          body: AppStrings.onboardingRadioDescription4,
                          image: _buildImage(AppAssets.radio),
                          decoration: pageDecoration,
                        ),
                      ],
                      onDone: _onIntroEnd,
                      showBackButton: true,
                      showSkipButton: false,
                      backStyle: material.TextButton.styleFrom(
                        alignment: Alignment.centerLeft,
                      ),
                      nextStyle: material.TextButton.styleFrom(
                        alignment: Alignment.centerRight,
                      ),
                      doneStyle: material.TextButton.styleFrom(
                        alignment: Alignment.centerRight,
                      ),
                      back: Text(
                        AppStrings.onboardingBack,
                        style: AppTextStyle.bold16Primary,
                      ),
                      next: Text(
                        AppStrings.onboardingNext,
                        style: AppTextStyle.bold16Primary,
                      ),
                      done: Text(
                        AppStrings.onboardingFinish,
                        style: AppTextStyle.bold16Primary,
                      ),
                      curve: Curves.fastLinearToSlowEaseIn,
                      controlsMargin: EdgeInsets.zero,
                      controlsPadding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      dotsDecorator: DotsDecorator(
                        size: Size(dotSize, dotSize),
                        color: AppColors.grayColor,
                        activeSize: Size(activeDotWidth, dotSize),
                        activeColor: AppColors.goldColor,
                        spacing: EdgeInsets.symmetric(
                          horizontal: isCompact ? 2 : 4,
                        ),
                        activeShape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(27),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}