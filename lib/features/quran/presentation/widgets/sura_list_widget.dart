import 'package:flutter/material.dart';
import 'package:islami/core/constants/app_colors.dart';
import 'package:islami/core/constants/app_routes.dart';
import 'package:islami/core/extensions/context_extension.dart';
import 'package:islami/features/quran/data/models/sura_model.dart';

import '../../../../core/constants/app_text_style.dart';
import 'item_sura.dart';

class SuraListWidget extends StatelessWidget {
  final List<SuraModel> suras;
  final Future<void> Function(SuraModel)? onSuraTap;

  const SuraListWidget({
    super.key,
    required this.suras,
    this.onSuraTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Suras List", style: AppTextStyle.bold16white),
        SizedBox(height: context.height * 0.01),
        ListView.separated(
          itemCount: suras.length,
          separatorBuilder: (context, index) => Divider(
            color: AppColors.whiteColor,
            height: 1,
            endIndent: context.width * 0.07,
            indent: context.width * 0.07,
          ),
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            final sura = suras[index];
            return InkWell(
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
              child: ItemSura(sura: sura),
            );
          },
        ),
      ],
    );
  }
}