import 'package:flutter/material.dart';
import 'package:islami/features/quran/data/models/sura_model.dart';

import '../../../../core/constants/app_text_style.dart';
import '../../../../core/extensions/context_extension.dart';
import 'recently_widgets.dart';

class MostRecentlyWidgets extends StatelessWidget {
  final List<SuraModel> recentSuras;
  final Future<void> Function(SuraModel)? onSuraTap;

  const MostRecentlyWidgets({
    super.key,
    required this.recentSuras,
    this.onSuraTap,
  });

  @override
  Widget build(BuildContext context) {
    if (recentSuras.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Most Recently", style: AppTextStyle.bold16white),
        SizedBox(height: context.height * 0.015),
        SizedBox(
          height: context.height * 0.18,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: recentSuras.length,
            separatorBuilder: (context, index) =>
                SizedBox(width: context.width * 0.03),
            itemBuilder: (context, index) => RecentlyWidgets(
              sura: recentSuras[index],
              onSuraTap: onSuraTap,
            ),
          ),
        ),
      ],
    );
  }
}