import 'dart:convert';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:islami/core/constants/app_colors.dart';
import 'package:islami/core/extensions/context_extension.dart';
import 'package:islami/features/radio/data/models/radio_model.dart';

import '../widgets/radio_list_widgets.dart';
import '../widgets/reciters_list_widget.dart';
import '../widgets/tab_widget.dart';

class RadioScreen extends StatefulWidget {
  const RadioScreen({super.key});

  @override
  State<RadioScreen> createState() => _RadioScreenState();
}

class _RadioScreenState extends State<RadioScreen> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  int selectedIndex = 0;
  bool isLoading = true;

  var radioList = <RadioModel>[];
  var recitersList = <RadioModel>[];

  @override
  void initState() {
    super.initState();
    _fetchAudioData();
  }

  Future<void> _fetchAudioData() async {
    try {
      final radioRes = await http.get(
        Uri.parse('https://mp3quran.net/api/v3/radios?language=eng'),
      );
      final recitersRes = await http.get(
        Uri.parse('https://www.mp3quran.net/api/v3/reciters?language=eng'),
      );

      final loadedRadios = <RadioModel>[];
      final loadedReciters = <RadioModel>[];

      if (radioRes.statusCode == 200) {
        final data = jsonDecode(radioRes.body);
        final List radios = data['radios'] ?? [];
        for (int i = 0; i < radios.length; i++) {
          loadedRadios.add(
            RadioModel(
              id: radios[i]['id'] ?? i,
              name: radios[i]['name'] ?? 'Quran Radio',
              url: radios[i]['url'] ?? '',
              isMuted: false,
              isPlaying: false,
            ),
          );
        }
      }

      if (recitersRes.statusCode == 200) {
        final data = jsonDecode(recitersRes.body);
        final List reciters = data['reciters'] ?? [];
        for (int i = 0; i < reciters.length; i++) {
          final List moshaf = reciters[i]['moshaf'] ?? [];
          if (moshaf.isNotEmpty && moshaf[0]['server'] != null) {
            final String server = moshaf[0]['server'];
            // تشغيل سورة الفاتحة (001.mp3) أو البقرة (002.mp3) من خادم القارئ الرسمي المحدث
            final String audioUrl = '${server}001.mp3';
            loadedReciters.add(
              RadioModel(
                id: reciters[i]['id'] ?? i,
                name: reciters[i]['name'] ?? 'Reciter',
                url: audioUrl,
                isMuted: false,
                isPlaying: false,
              ),
            );
          }
        }
      }

      if (mounted) {
        setState(() {
          radioList = loadedRadios.isNotEmpty ? loadedRadios : _fallbackRadios();
          recitersList =
          loadedReciters.isNotEmpty ? loadedReciters : _fallbackReciters();
          isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          radioList = _fallbackRadios();
          recitersList = _fallbackReciters();
          isLoading = false;
        });
      }
    }
  }

  List<RadioModel> _fallbackRadios() {
    return [
      RadioModel(
        id: 0,
        name: 'Radio Ibrahim Al-Akdar',
        url: 'https://backup.qurango.net/radio/ibrahim_alakdar',
        isMuted: false,
        isPlaying: false,
      ),
      RadioModel(
        id: 1,
        name: 'Radio Al-Qaria Yassen',
        url: 'https://backup.qurango.net/radio/alqaria_yassen',
        isMuted: false,
        isPlaying: false,
      ),
      RadioModel(
        id: 2,
        name: 'Radio Ahmed Al-trabulsi',
        url: 'https://backup.qurango.net/radio/ahmed_altrabulsi',
        isMuted: false,
        isPlaying: false,
      ),
      RadioModel(
        id: 3,
        name: 'Radio Addokali Mohammad Alalim',
        url: 'https://backup.qurango.net/radio/addokali_mohammad_alalim',
        isMuted: false,
        isPlaying: false,
      ),
    ];
  }

  List<RadioModel> _fallbackReciters() {
    return [
      RadioModel(
        id: 0,
        name: 'Ibrahim Al-Akdar',
        url: 'https://server6.mp3quran.net/akdr/001.mp3',
        isMuted: false,
        isPlaying: false,
      ),
      RadioModel(
        id: 1,
        name: 'Mishary Rashid Alafasy',
        url: 'https://server8.mp3quran.net/afs/001.mp3',
        isMuted: false,
        isPlaying: false,
      ),
      RadioModel(
        id: 2,
        name: 'Abdulbasit Abdulsamad',
        url: 'https://server7.mp3quran.net/basit/001.mp3',
        isMuted: false,
        isPlaying: false,
      ),
      RadioModel(
        id: 3,
        name: 'Maher Al Muaiqly',
        url: 'https://server12.mp3quran.net/maher/001.mp3',
        isMuted: false,
        isPlaying: false,
      ),
    ];
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  void _stopAll() {
    for (int i = 0; i < radioList.length; i++) {
      radioList[i] = RadioModel(
        id: radioList[i].id,
        name: radioList[i].name,
        url: radioList[i].url,
        isPlaying: false,
        isMuted: radioList[i].isMuted,
      );
    }
    for (int i = 0; i < recitersList.length; i++) {
      recitersList[i] = RadioModel(
        id: recitersList[i].id,
        name: recitersList[i].name,
        url: recitersList[i].url,
        isPlaying: false,
        isMuted: recitersList[i].isMuted,
      );
    }
  }

  Future<void> _toggleRadioPlay(int index) async {
    final wasPlaying = radioList[index].isPlaying;
    await _audioPlayer.stop();

    setState(() {
      _stopAll();
      if (!wasPlaying) {
        radioList[index] = RadioModel(
          id: radioList[index].id,
          name: radioList[index].name,
          url: radioList[index].url,
          isPlaying: true,
          isMuted: radioList[index].isMuted,
        );
      }
    });

    if (!wasPlaying && radioList[index].url.isNotEmpty) {
      try {
        await _audioPlayer.setVolume(radioList[index].isMuted ? 0.0 : 1.0);
        await _audioPlayer.play(UrlSource(radioList[index].url));
      } catch (e) {
        if (mounted) {
          setState(() => _stopAll());
        }
      }
    }
  }

  Future<void> _toggleRadioMute(int index) async {
    final newMuted = !radioList[index].isMuted;
    setState(() {
      radioList[index] = RadioModel(
        id: radioList[index].id,
        name: radioList[index].name,
        url: radioList[index].url,
        isPlaying: radioList[index].isPlaying,
        isMuted: newMuted,
      );
    });

    if (radioList[index].isPlaying) {
      await _audioPlayer.setVolume(newMuted ? 0.0 : 1.0);
    }
  }

  Future<void> _toggleReciterPlay(int index) async {
    final wasPlaying = recitersList[index].isPlaying;
    await _audioPlayer.stop();

    setState(() {
      _stopAll();
      if (!wasPlaying) {
        recitersList[index] = RadioModel(
          id: recitersList[index].id,
          name: recitersList[index].name,
          url: recitersList[index].url,
          isPlaying: true,
          isMuted: recitersList[index].isMuted,
        );
      }
    });

    if (!wasPlaying && recitersList[index].url.isNotEmpty) {
      try {
        await _audioPlayer.setVolume(recitersList[index].isMuted ? 0.0 : 1.0);
        await _audioPlayer.play(UrlSource(recitersList[index].url));
      } catch (e) {
        if (mounted) {
          setState(() => _stopAll());
        }
      }
    }
  }

  Future<void> _toggleReciterMute(int index) async {
    final newMuted = !recitersList[index].isMuted;
    setState(() {
      recitersList[index] = RadioModel(
        id: recitersList[index].id,
        name: recitersList[index].name,
        url: recitersList[index].url,
        isPlaying: recitersList[index].isPlaying,
        isMuted: newMuted,
      );
    });

    if (recitersList[index].isPlaying) {
      await _audioPlayer.setVolume(newMuted ? 0.0 : 1.0);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: context.width * 0.03),
      child: Column(
        children: [
          Row(
            children: [
              TabWidget(
                title: 'Radio',
                isSelected: selectedIndex == 0,
                onTap: () {
                  if (selectedIndex != 0) {
                    setState(() {
                      selectedIndex = 0;
                    });
                  }
                },
              ),
              TabWidget(
                title: 'Reciters',
                isSelected: selectedIndex == 1,
                onTap: () {
                  if (selectedIndex != 1) {
                    setState(() {
                      selectedIndex = 1;
                    });
                  }
                },
              ),
            ],
          ),
          SizedBox(height: context.height * 0.015),
          if (isLoading)
            Expanded(
              child: Center(
                child: CircularProgressIndicator(color: AppColors.goldColor),
              ),
            )
          else ...[
            if (selectedIndex == 0)
              RadioListWidget(
                radioList: radioList,
                onItemTap: _toggleRadioPlay,
                onMuteTap: _toggleRadioMute,
              ),
            if (selectedIndex == 1)
              RecitersListWidget(
                recitersList: recitersList,
                onItemTap: _toggleReciterPlay,
                onMuteTap: _toggleReciterMute,
              ),
          ],
        ],
      ),
    );
  }
}