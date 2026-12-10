import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:islami/core/constants/app_assets.dart';
import 'package:islami/core/constants/app_colors.dart';
import 'package:islami/core/constants/app_text_style.dart';
import 'package:islami/core/extensions/context_extension.dart';
import 'package:islami/features/quran/data/models/sura_model.dart';

import '../widgets/ayah_text_widget.dart';

class SouraDetailsScreen extends StatefulWidget {
  const SouraDetailsScreen({super.key});

  @override
  State<SouraDetailsScreen> createState() => _SouraDetailsScreenState();
}

class _SouraDetailsScreenState extends State<SouraDetailsScreen> {
  List suraLines = [];
  int selectedVerseIndex = -1;
  bool isCardsView = true;

  bool isLoading = true;
  bool isInitialized = false;
  String? errorMessage;

  late SuraModel sura;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!isInitialized) {
      sura = ModalRoute.of(context)!.settings.arguments as SuraModel;
      readSura(sura.id);
      isInitialized = true;
    }
  }

  Future<void> readSura(int suraId) async {
    try {
      final content = await rootBundle.loadString(
        'assets/Suras/${suraId + 1}.txt',
      );

      if (!mounted) return;

      setState(() {
        suraLines = content
            .split('\n')
            .map((line) => line.trim())
            .where((line) => line.isNotEmpty)
            .toList();

        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        errorMessage = 'Failed to load Sura';
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(sura.englishName),
        actions: [
          IconButton(
            tooltip: isCardsView ? 'عرض متصل' : 'عرض بطاقات',
            icon: Icon(
              isCardsView
                  ? Icons.article_outlined
                  : Icons.view_agenda_outlined,
              color: AppColors.goldColor,
            ),
            onPressed: () {
              setState(() {
                isCardsView = !isCardsView;
              });
            },
          ),
        ],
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
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: context.width * 0.025,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                    Text(
                      sura.name,
                      style: AppTextStyle.bold24Primary.copyWith(
                        fontFamily: 'Amiri',
                      ),
                    ),
                  ],
                ),
                SizedBox(height: context.height * 0.015),
                Expanded(
                  child: isLoading
                      ? Center(
                    child: CircularProgressIndicator(
                      color: AppColors.goldColor,
                    ),
                  )
                      : errorMessage != null
                      ? Center(
                    child: Text(
                      errorMessage!,
                      style: AppTextStyle.bold16white,
                    ),
                  )
                      : isCardsView
                      ? ListView.separated(
                    physics: const BouncingScrollPhysics(),
                    padding: EdgeInsets.only(
                      left: context.width * 0.04,
                      right: context.width * 0.04,
                      bottom: context.height * 0.14,
                    ),
                    itemCount: suraLines.length,
                    separatorBuilder: (context, index) =>
                        SizedBox(height: context.height * 0.015),
                    itemBuilder: (context, index) {
                      final bool isSelected =
                          selectedVerseIndex == index;
                      final String ayah = suraLines[index];

                      return InkWell(
                        borderRadius: BorderRadius.circular(15),
                        onTap: () {
                          setState(() {
                            selectedVerseIndex =
                            isSelected ? -1 : index;
                          });
                        },
                        child: AnimatedContainer(
                          duration:
                          const Duration(milliseconds: 200),
                          padding: EdgeInsets.symmetric(
                            horizontal: context.width * 0.04,
                            vertical: context.height * 0.018,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColors.goldColor
                                : AppColors.blackColor
                                .withOpacity(0.75),
                            borderRadius:
                            BorderRadius.circular(15),
                            border: Border.all(
                              color: AppColors.goldColor,
                              width: 1.5,
                            ),
                          ),
                          child: Text(
                            '[${index + 1}] $ayah',
                            textAlign: TextAlign.center,
                            textDirection: TextDirection.rtl,
                            style: TextStyle(
                              fontFamily: 'Amiri',
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              height: 1.8,
                              color: isSelected
                                  ? AppColors.blackColor
                                  : AppColors.goldColor,
                            ),
                          ),
                        ),
                      );
                    },
                  )
                      : SingleChildScrollView(
                    padding: EdgeInsets.only(
                      bottom: context.height * 0.14,
                    ),
                    child: AyahTextWidget(
                      ayahs: List<String>.from(suraLines),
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