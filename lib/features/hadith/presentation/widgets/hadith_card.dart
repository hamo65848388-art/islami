import 'package:flutter/material.dart';
import 'package:islami/core/constants/app_colors.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_text_style.dart';
import '../../../../core/extensions/context_extension.dart';
import '../../data/models/hadith_model.dart';

class HadithCard extends StatelessWidget {
  final HadithModel hadith;

  const HadithCard({
    super.key,
    required this.hadith,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(
        vertical: 12,
        horizontal: 4,
      ),
      elevation: 3,
      color: AppColors.goldColor,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        children: [
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Image.asset(
              AppAssets.imgBottomDecoration,
              width: double.infinity,
              color: AppColors.blackColor,
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            top: context.width * 0.18,
            bottom: context.width * 0.18,
            left: context.width * 0.075,
            right: context.width * 0.075,
            child: Image.asset(
              AppAssets.welcomeReading,
              width: double.infinity,
              fit: BoxFit.contain,
              color: AppColors.blackColor.withValues(alpha: 0.25),
            ),
          ),
          Column(
            children: [
              // Header
              Stack(
                alignment: Alignment.center,
                children: [
                  Padding(
                    padding: EdgeInsets.all(
                      context.width * 0.025,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Image.asset(
                          AppAssets.imgLeftCorner,
                          color: AppColors.blackColor,
                          width: context.width * 0.18,
                        ),
                        Image.asset(
                          AppAssets.imgRightCorner,
                          color: AppColors.blackColor,
                          width: context.width * 0.18,
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: context.width * 0.20,
                    ),
                    child: Text(
                      hadith.title.replaceAll('الحد يث', 'الحديث'),
                      textAlign: TextAlign.center,
                      style: AppTextStyle.bold24black,
                    ),
                  ),
                ],
              ),

              // Hadith Content
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.only(
                    right: context.width * 0.065,
                    left: context.width * 0.065,
                    top: context.width * 0.02,
                    bottom: context.height * 0.09,
                  ),
                  child: Text(
                    hadith.content,
                    textDirection: TextDirection.rtl,
                    textAlign: TextAlign.justify,
                    style: AppTextStyle.bold16Black,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}