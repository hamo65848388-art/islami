
import 'package:flutter/material.dart';

import 'package:islami/core/constants/app_assets.dart';
import 'package:islami/core/constants/app_text_style.dart';
import 'package:islami/core/extensions/context_extension.dart';
import 'package:islami/features/hadith/data/models/hadith_model.dart';

class HadithDetailsScreen extends StatelessWidget {

  const HadithDetailsScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final HadithModel hadith = ModalRoute.of(context)!.settings.arguments as HadithModel;
    return Scaffold(
      appBar: AppBar(
        title: Text("Hadith ${hadith.id}"),
      ),
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Image.asset(
                AppAssets.imgBottomDecoration,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            Column(
              children: [
                // Header Decoration
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: context.width * 0.025,
                      ),
                      child: Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                        children: [
                          Image.asset(
                            AppAssets.imgLeftCorner,
                            width: context.width * 0.18,
                          ),
                          Image.asset(
                            AppAssets.imgRightCorner,
                            width: context.width * 0.18,
                          ),
                        ],
                      ),
                    ),

                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: context.width * 0.22,
                      ),
                      child: Text(
                        hadith.title,
                        textAlign: TextAlign.center,
                        style: AppTextStyle.bold24Primary,
                      ),
                    ),
                  ],
                ),

                // Hadith Content
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.only(
                    right: context.width * 0.065,
                    left: context.width * 0.065,
                    top: context.width * 0.025,
                    bottom: context.height * 0.085,
                  ),
                    child: Text(
                      hadith.content,
                      textDirection: TextDirection.rtl,
                      textAlign: TextAlign.justify,
                      style: AppTextStyle.bold20Primary,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
