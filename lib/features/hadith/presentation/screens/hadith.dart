import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:islami/features/hadith/data/models/hadith_model.dart';

import '../../../../core/constants/app_routes.dart';
import '../../data/datasources/hadith_data_source.dart';
import '../widgets/hadith_card.dart';

class HadithScreen extends StatefulWidget {
  const HadithScreen({super.key});

  @override
  State<HadithScreen> createState() => _HadithScreenState();
}

class _HadithScreenState extends State<HadithScreen> {
  late Future<List<HadithModel>> hadithsFuture;

  @override
  void initState() {
    super.initState();
    hadithsFuture = HadithDataSource().loadHadiths();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<HadithModel>>(
      future: hadithsFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return const Center(child: Text('حدث خطأ أثناء تحميل الأحاديث'));
        }

        final hadiths = snapshot.data ?? [];

        if (hadiths.isEmpty) {
          return const Center(child: Text('لا توجد أحاديث'));
        }

        return LayoutBuilder(
          builder: (context, constraints) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 12.0),
              child: CarouselSlider.builder(
                itemCount: hadiths.length,
                itemBuilder: (context, index, realIndex) {
                  final hadith = hadiths[index];

                  return InkWell(
                    borderRadius: BorderRadius.circular(20),
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        AppRoutes.hadithDetails,
                        arguments: hadith,
                      );
                    },
                    child: HadithCard(hadith: hadith),
                  );
                },
                options: CarouselOptions(
                  height: constraints.maxHeight * 0.96,
                  viewportFraction: 0.78,
                  enlargeCenterPage: true,
                  enlargeFactor: 0.2,
                  enableInfiniteScroll: false,
                ),
              ),
            );
          },
        );
      },
    );
  }
}