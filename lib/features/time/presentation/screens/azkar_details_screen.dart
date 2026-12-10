import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami/core/constants/app_colors.dart';
import 'package:islami/core/constants/app_text_style.dart';
import 'package:islami/core/extensions/context_extension.dart';
import 'package:islami/features/time/data/models/azkar_model.dart';

class ZekrItem {
  final String text;
  final String description;
  int count;

  ZekrItem({
    required this.text,
    required this.description,
    required this.count,
  });
}

class AzkarDetailsScreen extends StatefulWidget {
  final AzkarModel azkar;

  const AzkarDetailsScreen({super.key, required this.azkar});

  @override
  State<AzkarDetailsScreen> createState() => _AzkarDetailsScreenState();
}

class _AzkarDetailsScreenState extends State<AzkarDetailsScreen> {
  List items = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadAzkarFromJson();
  }

  String _mapTitleToJsonKey(String title) {
    final t = title.toLowerCase();
    if (t.contains('morning') || t.contains('الصباح')) return 'أذكار الصباح';
    if (t.contains('evening') || t.contains('المساء')) return 'أذكار المساء';
    if (t.contains('waking') || t.contains('الاستيقاظ')) return 'أذكار الاستيقاظ';
    if (t.contains('sleep') || t.contains('النوم')) return 'أذكار النوم';
    if (t.contains('prayer') || t.contains('الصلاة')) {
      return 'أذكار بعد السلام من الصلاة المفروضة';
    }
    if (t.contains('tasbih') || t.contains('تسابيح')) return 'تسابيح';
    if (t.contains('quran') || t.contains('قرآنية')) return 'أدعية قرآنية';
    if (t.contains('prophet') || t.contains('الأنبياء')) return 'أدعية الأنبياء';
    return title;
  }

  String _cleanText(String raw) {
    return raw
        .replaceAll(r'\n', ' ')
        .replaceAll("', '", ' ')
        .replaceAll("',", '')
        .replaceAll("'", '')
        .replaceAll('"', '')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
  }

  Future<void> _loadAzkarFromJson() async {
    try {
      final jsonString = await rootBundle.loadString('assets/azkar.json');
      final Map decoded = jsonDecode(jsonString);
      final String categoryKey = _mapTitleToJsonKey(widget.azkar.title);
      final List rawList = decoded[categoryKey] ?? [];

      final List parsedItems = [];

      void parseEntry(dynamic entry) {
        if (entry is List) {
          for (final subEntry in entry) {
            parseEntry(subEntry);
          }
        } else if (entry is Map) {
          final String content = entry['content']?.toString() ?? '';
          final String countStr = entry['count']?.toString() ?? '1';
          if (content.toLowerCase() == 'stop' ||
              countStr.toLowerCase() == 'stop' ||
              content.trim().isEmpty) {
            return;
          }

          final int count = int.tryParse(countStr) ?? 1;
          final String description = entry['description']?.toString() ?? '';

          parsedItems.add(
            ZekrItem(
              text: _cleanText(content),
              description: _cleanText(description),
              count: count,
            ),
          );
        }
      }

      for (final item in rawList) {
        parseEntry(item);
      }

      if (mounted) {
        setState(() {
          items = parsedItems;
          isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blackColor,
      appBar: AppBar(
        backgroundColor: AppColors.blackColor,
        iconTheme: IconThemeData(color: AppColors.goldColor),
        title: Text(
          widget.azkar.title,
          style: AppTextStyle.bold20white.copyWith(color: AppColors.goldColor),
        ),
        centerTitle: true,
      ),
      body: isLoading
          ? Center(
        child: CircularProgressIndicator(color: AppColors.goldColor),
      )
          : items.isEmpty
          ? Center(
        child: Text(
          'لا توجد أذكار متاحة لهذا القسم',
          style: AppTextStyle.bold16white,
        ),
      )
          : ListView.separated(
        padding: EdgeInsets.all(context.width * 0.04),
        physics: const BouncingScrollPhysics(),
        itemCount: items.length,
        separatorBuilder: (context, index) =>
            SizedBox(height: context.height * 0.02),
        itemBuilder: (context, index) {
          final ZekrItem item = items[index];
          final int remaining = item.count;

          return InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () {
              if (remaining > 0) {
                setState(() {
                  item.count = remaining - 1;
                });
              }
            },
            child: Container(
              padding: EdgeInsets.all(context.width * 0.04),
              decoration: BoxDecoration(
                color: AppColors.blackColor,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: remaining == 0
                      ? Colors.green
                      : AppColors.goldColor,
                  width: 1.5,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    item.text,
                    textAlign: TextAlign.center,
                    textDirection: TextDirection.rtl,
                    style:
                    AppTextStyle.bold20white.copyWith(height: 1.8),
                  ),
                  if (item.description.isNotEmpty) ...[
                    SizedBox(height: context.height * 0.01),
                    Text(
                      item.description,
                      textAlign: TextAlign.center,
                      textDirection: TextDirection.rtl,
                      style: AppTextStyle.bold14white.copyWith(
                        color: AppColors.goldColor.withOpacity(0.85),
                      ),
                    ),
                  ],
                  SizedBox(height: context.height * 0.015),
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      color: remaining == 0
                          ? Colors.green.withOpacity(0.2)
                          : AppColors.goldColor,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      remaining == 0
                          ? 'تم ✓'
                          : 'التكرار المتبقي: $remaining',
                      textAlign: TextAlign.center,
                      style: remaining == 0
                          ? AppTextStyle.bold16white
                          .copyWith(color: Colors.green)
                          : AppTextStyle.bold16white.copyWith(
                          color: AppColors.blackColor),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}