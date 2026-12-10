import 'package:flutter/material.dart';
import 'package:islami/core/constants/app_routes.dart';
import 'package:islami/features/quran/data/models/sura_model.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_style.dart';
import '../../../../core/extensions/context_extension.dart';

class RecentlyWidgets extends StatelessWidget {
  final SuraModel sura;
  final Future<void> Function(SuraModel)? onSuraTap;

  const RecentlyWidgets({
    super.key,
    required this.sura,
    this.onSuraTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () async {
        if (onSuraTap != null) {
          await onSuraTap!(sura);
        }
        if (!context.mounted) return;
        await Navigator.pushNamed(
          context,
          AppRoutes.souraDetails,
          arguments: sura,
        );
      },
      child: Container(
        padding: EdgeInsets.all(context.width * 0.03),
        decoration: BoxDecoration(
          color: AppColors.goldColor,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(sura.englishName, style: AppTextStyle.bold24black),
                Text(sura.name, style: AppTextStyle.bold24black),
                Text("${sura.numberOfAyahs} Verses", style: AppTextStyle.bold14black),
              ],
            ),
            SizedBox(width: context.width * 0.02),
            Image.asset(
              AppAssets.imgMostRecent,
              width: context.width * 0.3,
              height: context.width * 0.3,
              fit: BoxFit.contain,
            ),
          ],
        ),
      ),
    );
  }
}