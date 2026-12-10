import 'package:islami/features/quran/data/constants/quran_constants.dart';

class SuraModel {
  final int id;
  final String name;
  final String englishName;
  final String numberOfAyahs;

  SuraModel({
    required this.id,
    required this.name,
    required this.englishName,
    required this.numberOfAyahs,
  });
  static List<SuraModel> suras = List.generate(
    114,
    (index) => SuraModel(
      id: index ,
      name: QuranConstants.arabicAuranSuras[index],
      englishName: QuranConstants.englishQuranSurahs[index],
      numberOfAyahs: QuranConstants.AyaNumber[index],
    ),
  );
}
