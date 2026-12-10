import 'package:flutter/material.dart';
import 'package:islami/core/constants/app_colors.dart';
import 'package:islami/core/constants/app_text_style.dart';
import 'package:islami/core/extensions/context_extension.dart';

class TabWidget extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;
  const TabWidget({
    super.key,
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.all(context.width * 0.03),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.goldColor : AppColors.blackWithOpacity70,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(child: Text(title, style: isSelected ? AppTextStyle.bold16Black : AppTextStyle.bold16white)),
        ),
      ),
    );
  }
}
