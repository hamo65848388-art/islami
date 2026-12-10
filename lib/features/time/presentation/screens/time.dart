import 'package:flutter/material.dart';
import 'package:islami/core/constants/app_colors.dart';
import 'package:islami/core/constants/app_text_style.dart';
import 'package:islami/core/extensions/context_extension.dart';
import 'package:islami/features/time/data/models/azkar_model.dart';
import 'package:islami/features/time/presentation/screens/azkar_details_screen.dart';
import 'package:islami/features/time/presentation/widgets/time_widget_all.dart';

class TimeScreen extends StatelessWidget {
  const TimeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: context.width * 0.04),
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const TimeWidgetAll(),
            SizedBox(height: context.height * 0.02),
            Text("Azkar", style: AppTextStyle.bold16white),
            SizedBox(height: context.height * 0.02),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: context.height * 0.02,
                crossAxisSpacing: context.width * 0.04,
                childAspectRatio: 0.85,
              ),
              itemCount: AzkarModel.azkarList.length,
              itemBuilder: (context, index) {
                final azkar = AzkarModel.azkarList[index];

                return InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => AzkarDetailsScreen(azkar: azkar),
                      ),
                    );
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: context.width * 0.03,
                      vertical: context.height * 0.015,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.blackColor.withOpacity(0.6),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppColors.goldColor, width: 2),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Image.asset(
                              azkar.imgPath,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        Text(
                          azkar.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyle.bold20white,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            SizedBox(height: context.height * 0.03),
          ],
        ),
      ),
    );
  }
}