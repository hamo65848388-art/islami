import 'package:flutter/material.dart';
import 'package:islami/core/extensions/context_extension.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/models/sura_model.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/most_recently_widgets.dart';
import '../widgets/sura_list_widget.dart';

class QuranScreen extends StatefulWidget {
  const QuranScreen({super.key});

  @override
  State<QuranScreen> createState() => _QuranScreenState();
}

class _QuranScreenState extends State<QuranScreen> {
  static const String _recentSurasKey = 'recent_suras_ids';

  var filteredSuras = SuraModel.suras;
  var recentSuras = <SuraModel>[];
  String searchQuery = '';

  @override
  void initState() {
    super.initState();
    _loadRecentSuras();
  }

  Future<void> _loadRecentSuras() async {
    final prefs = await SharedPreferences.getInstance();
    final savedIds = prefs.getStringList(_recentSurasKey) ?? [];

    final loaded = <SuraModel>[];
    for (final idStr in savedIds) {
      final id = int.tryParse(idStr);
      if (id != null && id >= 0 && id < SuraModel.suras.length) {
        loaded.add(SuraModel.suras[id]);
      }
    }

    if (mounted) {
      setState(() {
        recentSuras = loaded;
      });
    }
  }

  Future<void> _saveRecentSura(SuraModel sura) async {
    final prefs = await SharedPreferences.getInstance();
    final savedIds = prefs.getStringList(_recentSurasKey) ?? [];
    final idStr = sura.id.toString();

    savedIds.remove(idStr);
    savedIds.insert(0, idStr);
    if (savedIds.length > 5) {
      savedIds.removeLast();
    }

    await prefs.setStringList(_recentSurasKey, savedIds);
    await _loadRecentSuras();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: context.width * 0.04),
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CustomTextField(onChanged: onChanged),
            SizedBox(height: context.height * 0.02),
            if (searchQuery.isEmpty && recentSuras.isNotEmpty) ...[
              MostRecentlyWidgets(
                recentSuras: recentSuras,
                onSuraTap: _saveRecentSura,
              ),
              SizedBox(height: context.height * 0.02),
            ],
            SuraListWidget(
              suras: filteredSuras,
              onSuraTap: _saveRecentSura,
            ),
            SizedBox(height: context.height * 0.02),
          ],
        ),
      ),
    );
  }

  void onChanged(String value) {
    searchQuery = value.trim();
    if (searchQuery.isEmpty) {
      filteredSuras = SuraModel.suras;
    } else {
      final queryLower = searchQuery.toLowerCase();
      final queryNormalized = _normalizeArabic(searchQuery);

      filteredSuras = SuraModel.suras.where((sura) {
        final matchEn = sura.englishName.toLowerCase().contains(queryLower);
        final matchAr = _normalizeArabic(sura.name).contains(queryNormalized);
        return matchEn || matchAr;
      }).toList();
    }
    setState(() {});
  }

  String _normalizeArabic(String text) {
    return text
        .replaceAll('أ', 'ا')
        .replaceAll('إ', 'ا')
        .replaceAll('آ', 'ا')
        .replaceAll('ة', 'ه')
        .replaceAll('ى', 'ي');
  }
}