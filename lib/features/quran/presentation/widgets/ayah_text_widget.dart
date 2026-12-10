import 'package:flutter/material.dart';
import 'package:islami/core/constants/app_colors.dart';
import 'package:islami/core/extensions/context_extension.dart';

import '../../../../core/constants/app_text_style.dart';

class AyahTextWidget extends StatelessWidget {
  final List<String> ayahs;

  const AyahTextWidget({super.key, required this.ayahs});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.all(context.width * 0.025),
      child: RichText(
        textAlign: TextAlign.center,
        textDirection: TextDirection.rtl,
        text: TextSpan(
          children: [
            for (int i = 0; i < ayahs.length; i++) ...[
              TextSpan(
                text: '${ayahs[i]} ',
                style: AppTextStyle.bold24Primary.copyWith(
                  fontFamily: 'Amiri',
                  fontFamilyFallback: const ['Janna'],
                ),
              ),
              WidgetSpan(
                alignment: PlaceholderAlignment.middle,
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: 28,
                  height: 28,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.goldColor),
                  ),
                  child: Text(
                    '${i + 1}',
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.goldColor,
                    ),
                  ),
                ),
              ),
              const TextSpan(text: ' '),
            ],
          ],
        ),
      ),
    );
  }
}
