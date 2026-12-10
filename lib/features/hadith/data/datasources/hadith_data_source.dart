import 'package:flutter/services.dart';

import '../models/hadith_model.dart';

class HadithDataSource {
  Future<List<HadithModel>> loadHadiths() async {
    final hadiths = <HadithModel>[];

    for (int i = 1; i <= 50; i++) {
      try {
        final text = await rootBundle.loadString('assets/Hadeeth/h$i.txt');
        final lines = text.trim().split('\n');

        if (lines.isNotEmpty) {
          hadiths.add(
            HadithModel(
              id: i,
              title: lines.first.trim(),
              content: lines.skip(1).join('\n').trim(),
            ),
          );
        }
      } catch (e) {
        // يتجاوز الملف في حال عدم وجوده أو اختلاف رقمه
      }
    }

    return hadiths;
  }
}