import 'package:flutter/material.dart';

import 'package:islami/core/constants/app_assets.dart';
import 'package:islami/core/extensions/context_extension.dart';

import '../../../../core/constants/app_text_style.dart';

class SabhaScreen extends StatefulWidget {
  const SabhaScreen({super.key});

  @override
  State<SabhaScreen> createState() => _SabhaScreenState();
}

class _SabhaScreenState extends State<SabhaScreen> {
  List<String> tasbeeh = [
    'سُبْحَانَ اللَّهِ',
    'الْحَمْدُ لِلَّهِ',
    'اللَّهُ أَكْبَرُ',
    "لَا إِلَهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ، لَهُ الْمُلْكُ وَلَهُ الْحَمْدُ وَهُوَ عَلَى كُلِّ شَيْءٍ قَدِيرٌ",
  ];
  int count = 0;
  int tasbeehIndex = 0;
  double turns = 0;
  int totalCount = 0;
  //  bool isCompleted = false;
  void onSebhaTap() {
  
    setState(() {
      count++;
      totalCount++;

      turns = totalCount / 30;

      if (tasbeehIndex < 3 && count == 33) {
        tasbeehIndex++;
        count = 0;
      } else if (tasbeehIndex == 3 && count == 1) {
        tasbeehIndex = 0;
        count = 0;
      }
    });
  }

  void resetSebha() {
    setState(() {
      count = 0;
      totalCount = 0;
      tasbeehIndex = 0;
      turns = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(context.width * 0.05),
            child: Column(
              children: [
                Text(
                  'سَبِّحِ اسْمَ رَبِّكَ الأَعْلَى',
                  style: AppTextStyle.bold30White,
                  textAlign: TextAlign.center,
                ),

                SizedBox(height: context.height * 0.025),

                SizedBox(
                  width: constraints.maxWidth,
                  child: AspectRatio(
                    aspectRatio: 0.65,
                    child: Stack(
                      alignment: Alignment.topCenter,
                      children: [
                        Positioned(
                          top: 0,
                          child: Image.asset(
                            AppAssets.sebhaHead,
                            height: 100,
                            width: context.width * 0.4,
                            fit: BoxFit.contain,
                          ),
                        ),

                        Positioned(
                          top: 90,
                          left: 0,
                          right: 0,
                          child: GestureDetector(
                            onTap: onSebhaTap,
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                Positioned(
                                  left: constraints.maxWidth * 0.2,
                                  right: constraints.maxWidth * 0.2,
                                  child: Column(
                                    spacing: constraints.maxHeight * 0.02,
                                    children: [
                                      Text(
                                        tasbeeh[tasbeehIndex],
                                        textAlign: TextAlign.center,
                                        style: AppTextStyle.bold20white,
                                      ),
                                      Text(
                                        count.toString(),
                                        textAlign: TextAlign.center,
                                        style: AppTextStyle.bold30White,
                                      ),
                                    ],
                                  ),
                                ),
                                AnimatedRotation(
                                  turns: turns,
                                  duration: const Duration(milliseconds: 300),
                                  curve: Curves.easeInOut,
                                  child: Image.asset(
                                    AppAssets.sebhaBody,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
