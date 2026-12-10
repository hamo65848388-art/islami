import 'package:islami/core/constants/app_assets.dart';

class AzkarModel {
  final String title;
  final String imgPath;
  AzkarModel({required this.title, required this.imgPath});

  static List<AzkarModel> azkarList = [
    AzkarModel(title: "Morning Azkar", imgPath: AppAssets.azkarSabah),
    AzkarModel(title: "Evening Azkar", imgPath: AppAssets.azkarMasan),
    AzkarModel(title: "After Prayer Azkar", imgPath: AppAssets.azkarSabah),
    AzkarModel(title: "Tasbih", imgPath: AppAssets.azkarMasan),
    AzkarModel(title: "Waking Azkar", imgPath: AppAssets.azkarSabah),
    AzkarModel(title: "Sleeping Azkar", imgPath: AppAssets.azkarMasan),
    AzkarModel(title: "Quranic Duas", imgPath: AppAssets.azkarSabah),
    AzkarModel(title: "Prophets Duas", imgPath: AppAssets.azkarMasan),
  ];
}