import 'package:flutter/material.dart';
import 'package:islami/core/constants/app_assets.dart';
import 'package:islami/core/constants/app_text_style.dart';
import 'package:islami/core/extensions/context_extension.dart';
import 'package:islami/features/quran/data/models/sura_model.dart';

class ItemSura extends StatelessWidget {
  final SuraModel sura;
  const ItemSura({super.key, required this.sura});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.symmetric(vertical: context.height * 0.008),
      child: Row(
        children:[
          Stack(
            alignment: .center,
            children:[
              Image.asset(AppAssets.starIcon, ),
              Text("${sura.id+1}",style: AppTextStyle.bold20white.copyWith(fontSize: 12),),
              
            ]
          ),
          SizedBox(width: context.width*0.04,),
          Column(
            spacing: context.height*0.004,
            mainAxisAlignment: .spaceBetween,
            crossAxisAlignment: .start,
            children:[
              Text(sura.englishName, style: AppTextStyle.bold20white,),
              Text("${sura.numberOfAyahs} Verses",style: AppTextStyle.bold14white,)
            ]
          ),
          Spacer(),
          Text(sura.name , style: AppTextStyle.bold20white,)
        ]
      ),
    );
  }
}