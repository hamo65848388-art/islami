import 'package:flutter/material.dart';
import 'package:islami/core/constants/app_assets.dart';
import 'package:islami/core/constants/app_colors.dart';
import 'package:islami/core/constants/app_text_style.dart';
import 'package:islami/core/extensions/context_extension.dart';
import 'package:islami/features/radio/data/models/radio_model.dart';

class RadioListWidget extends StatelessWidget {
  final List<RadioModel> radioList;
  final Function(int) onItemTap;
  final Function(int)? onMuteTap;

  const RadioListWidget({
    super.key,
    required this.radioList,
    required this.onItemTap,
    this.onMuteTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.builder(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.only(bottom: context.height * 0.02),
        itemCount: radioList.length,
        itemBuilder: (context, index) {
          final radio = radioList[index];
          return Container(
            margin: EdgeInsets.symmetric(vertical: context.width * 0.02),
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: AppColors.goldColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Stack(
              children: [
                Positioned(
                  bottom: radio.isPlaying ? -35 : 0,
                  left: radio.isPlaying ? -15 : 0,
                  right: radio.isPlaying ? -15 : 0,
                  child: radio.isPlaying
                      ? Image.asset(
                    AppAssets.bgPlayRadioItem,
                    fit: BoxFit.fill,
                    width: double.infinity,
                  )
                      : Image.asset(
                    AppAssets.imgBottomDecoration,
                    color: AppColors.blackWithOpacity20,
                    fit: BoxFit.fill,
                    width: double.infinity,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: context.width * 0.03,
                    vertical: context.width * 0.03,
                  ),
                  child: Column(
                    children: [
                      Text(
                        radio.name,
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyle.bold20Black,
                      ),
                      SizedBox(height: context.width * 0.03),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const IconButton(
                            icon: Icon(
                              Icons.stop_rounded,
                              color: Colors.transparent,
                              size: 30,
                            ),
                            onPressed: null,
                          ),
                          IconButton(
                            icon: Icon(
                              radio.isPlaying
                                  ? Icons.pause_rounded
                                  : Icons.play_arrow_rounded,
                              color: AppColors.blackColor,
                              size: 44,
                            ),
                            onPressed: () {
                              onItemTap(index);
                            },
                          ),
                          IconButton(
                            icon: Icon(
                              radio.isMuted
                                  ? Icons.volume_off_rounded
                                  : Icons.volume_up_rounded,
                              color: AppColors.blackColor,
                              size: 30,
                            ),
                            onPressed: () {
                              if (onMuteTap != null) {
                                onMuteTap!(index);
                              }
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}