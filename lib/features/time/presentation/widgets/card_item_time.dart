import 'package:flutter/material.dart';
import 'package:islami/core/constants/app_colors.dart';
import 'package:islami/core/constants/app_text_style.dart';
import 'package:islami/core/extensions/context_extension.dart';

class CardItemTime extends StatelessWidget {
  final String title;
  final String time;
  final bool isPM;

  const CardItemTime({
    super.key,
    required this.title,
    required this.time,
    required this.isPM,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: context.width * 0.01),
      padding: EdgeInsets.symmetric(
        horizontal: context.width * 0.02,
        vertical: context.height * 0.012,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.blackColor, AppColors.brown3Color],
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              title,
              maxLines: 1,
              style: AppTextStyle.bold16white,
            ),
          ),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              time,
              maxLines: 1,
              style: AppTextStyle.bold30White,
            ),
          ),
          Text(
            isPM ? "PM" : "AM",
            maxLines: 1,
            style: AppTextStyle.bold16white,
          ),
        ],
      ),
    );
  }
}