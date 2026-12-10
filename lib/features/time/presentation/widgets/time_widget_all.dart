import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:islami/core/constants/app_colors.dart';
import 'package:islami/core/constants/app_text_style.dart';
import 'package:islami/core/extensions/context_extension.dart';
import 'package:islami/features/time/presentation/widgets/card_item_time.dart';

class PrayerItem {
  final String title;
  final String time;
  final String period;
  final int hour24;
  final int minute;

  PrayerItem({
    required this.title,
    required this.time,
    required this.period,
    required this.hour24,
    required this.minute,
  });
}

class TimeWidgetAll extends StatefulWidget {
  const TimeWidgetAll({super.key});

  @override
  State<TimeWidgetAll> createState() => _TimeWidgetAllState();
}

class _TimeWidgetAllState extends State<TimeWidgetAll> {
  late final PageController _pageController;
  Timer? _timer;

  int selectedIndex = 2;
  bool isMuted = false;

  String gregorianDateText = '';
  String weekdayText = '';
  String hijriDateText = '...';
  String nextPrayRemaining = '--:--';
  int _lastFetchedDay = -1;

  List prayerTimes = [
    PrayerItem(title: 'الفجر', time: '05:00', period: 'AM', hour24: 5, minute: 0),
    PrayerItem(title: 'الشروق', time: '06:30', period: 'AM', hour24: 6, minute: 30),
    PrayerItem(title: 'الظهر', time: '12:00', period: 'PM', hour24: 12, minute: 0),
    PrayerItem(title: 'العصر', time: '03:15', period: 'PM', hour24: 15, minute: 15),
    PrayerItem(title: 'المغرب', time: '05:45', period: 'PM', hour24: 17, minute: 45),
    PrayerItem(title: 'العشاء', time: '07:05', period: 'PM', hour24: 19, minute: 5),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController(
      initialPage: selectedIndex,
      viewportFraction: 0.36,
    );
    _updateCurrentDate();
    _fetchPrayerTimesForToday();

    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      final now = DateTime.now();
      if (now.day != _lastFetchedDay) {
        _updateCurrentDate();
        _fetchPrayerTimesForToday();
      } else {
        _updateNextPrayerCountdown(autoScroll: false);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  void _updateCurrentDate() {
    final now = DateTime.now();
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    const weekdays = [
      'Monday', 'Tuesday', 'Wednesday', 'Thursday',
      'Friday', 'Saturday', 'Sunday'
    ];

    final dayStr = now.day.toString().padLeft(2, '0');
    final monthStr = months[now.month - 1];

    setState(() {
      gregorianDateText = '$dayStr $monthStr,\n${now.year}';
      weekdayText = weekdays[now.weekday - 1];
    });
  }

  Future<void> _fetchPrayerTimesForToday() async {
    final now = DateTime.now();
    _lastFetchedDay = now.day;

    final dayStr = now.day.toString().padLeft(2, '0');
    final monthStr = now.month.toString().padLeft(2, '0');
    final dateParam = '$dayStr-$monthStr-${now.year}';

    try {
      final url = Uri.parse(
        'https://api.aladhan.com/v1/timingsByCity/$dateParam?city=Cairo&country=Egypt&method=5',
      );
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final jsonBody = jsonDecode(response.body);
        final data = jsonBody['data'];
        final timings = data['timings'];
        final hijri = data['date']['hijri'];

        final hijriDay = hijri['day'].toString().padLeft(2, '0');
        final hijriMonthEn = hijri['month']['en'].toString();
        final hijriMonthShort =
        hijriMonthEn.length >= 3 ? hijriMonthEn.substring(0, 3) : hijriMonthEn;
        final hijriYear = hijri['year'].toString();

        final parsedList = [
          _parsePrayer('الفجر', timings['Fajr']),
          _parsePrayer('الشروق', timings['Sunrise']),
          _parsePrayer('الظهر', timings['Dhuhr']),
          _parsePrayer('العصر', timings['Asr']),
          _parsePrayer('المغرب', timings['Maghrib']),
          _parsePrayer('العشاء', timings['Isha']),
        ];

        if (mounted) {
          setState(() {
            hijriDateText = '$hijriDay $hijriMonthShort,\n$hijriYear';
            prayerTimes = parsedList;
          });
          _updateNextPrayerCountdown(autoScroll: true);
        }
      }
    } catch (_) {
      _updateNextPrayerCountdown(autoScroll: true);
    }
  }

  PrayerItem _parsePrayer(String title, String rawTime) {
    final cleanTime = rawTime.split(' ').first.trim();
    final parts = cleanTime.split(':');
    final hour24 = int.tryParse(parts[0]) ?? 0;
    final minute = int.tryParse(parts[1]) ?? 0;

    final isPM = hour24 >= 12;
    int hour12 = hour24 % 12;
    if (hour12 == 0) hour12 = 12;

    final formattedTime =
        '${hour12.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';

    return PrayerItem(
      title: title,
      time: formattedTime,
      period: isPM ? 'PM' : 'AM',
      hour24: hour24,
      minute: minute,
    );
  }

  void _updateNextPrayerCountdown({required bool autoScroll}) {
    final now = DateTime.now();
    int nextIndex = -1;
    DateTime? nextPrayerDateTime;

    for (int i = 0; i < prayerTimes.length; i++) {
      final PrayerItem p = prayerTimes[i];
      final candidate = DateTime(
        now.year,
        now.month,
        now.day,
        p.hour24,
        p.minute,
      );
      if (candidate.isAfter(now)) {
        nextIndex = i;
        nextPrayerDateTime = candidate;
        break;
      }
    }

    if (nextIndex == -1) {
      nextIndex = 0;
      final PrayerItem fajr = prayerTimes[0];
      nextPrayerDateTime = DateTime(
        now.year,
        now.month,
        now.day + 1,
        fajr.hour24,
        fajr.minute,
      );
    }

    final diff = nextPrayerDateTime!.difference(now);
    final hours = diff.inHours.toString().padLeft(2, '0');
    final minutes = (diff.inMinutes % 60).toString().padLeft(2, '0');

    if (mounted) {
      setState(() {
        nextPrayRemaining = '- $hours:$minutes';
        if (autoScroll) {
          selectedIndex = nextIndex;
        }
      });

      if (autoScroll && _pageController.hasClients) {
        _pageController.animateToPage(
          nextIndex,
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeInOut,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.brown2Color,
        borderRadius: BorderRadius.circular(40),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: context.width * 0.03),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Flexible(
                  child: Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      Positioned(
                        bottom: 0,
                        child: Container(
                          height: 45,
                          width: 45,
                          decoration: BoxDecoration(color: AppColors.goldColor),
                        ),
                      ),
                      Container(
                        height: 45,
                        width: 45,
                        decoration: BoxDecoration(
                          color: AppColors.brown2Color,
                          borderRadius: const BorderRadius.only(
                            bottomRight: Radius.circular(45),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8.0),
                        child: Text(
                          gregorianDateText,
                          style: AppTextStyle.bold16white,
                          textAlign: TextAlign.left,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: context.width * 0.08,
                    vertical: context.height * 0.02,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.goldColor,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(40),
                    ),
                  ),
                  child: Column(
                    children: [
                      Text(
                        'Pray Time',
                        style: AppTextStyle.bold20Primary.copyWith(
                          color: AppColors.blackWithOpacity70,
                        ),
                      ),
                      Text(weekdayText, style: AppTextStyle.bold20Black),
                    ],
                  ),
                ),
                Flexible(
                  child: Stack(
                    alignment: Alignment.bottomLeft,
                    children: [
                      Positioned(
                        bottom: 0,
                        child: Container(
                          height: 45,
                          width: 45,
                          decoration: BoxDecoration(color: AppColors.goldColor),
                        ),
                      ),
                      Container(
                        height: 45,
                        width: 45,
                        decoration: BoxDecoration(
                          color: AppColors.brown2Color,
                          borderRadius: const BorderRadius.only(
                            bottomLeft: Radius.circular(45),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8.0),
                        child: Text(
                          hijriDateText,
                          style: AppTextStyle.bold16white,
                          textAlign: TextAlign.right,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: context.height * 0.01),
            decoration: BoxDecoration(
              color: AppColors.goldColor,
              borderRadius: BorderRadius.circular(40),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  height: context.height * 0.19,
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: prayerTimes.length,
                    physics: const BouncingScrollPhysics(),
                    onPageChanged: (index) {
                      setState(() {
                        selectedIndex = index;
                      });
                    },
                    itemBuilder: (context, index) {
                      final PrayerItem prayer = prayerTimes[index];
                      return Center(
                        child: AnimatedScale(
                          scale: selectedIndex == index ? 1.0 : 0.85,
                          duration: const Duration(milliseconds: 250),
                          curve: Curves.easeInOut,
                          child: CardItemTime(
                            title: prayer.title,
                            time: prayer.time,
                            isPM: prayer.period == 'PM',
                          ),
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(height: context.height * 0.01),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    const Icon(Icons.volume_off_rounded, color: Colors.transparent),
                    RichText(
                      text: TextSpan(
                        text: 'Next Pray ',
                        style: AppTextStyle.bold16Primary.copyWith(
                          color: AppColors.blackWithOpacity70,
                        ),
                        children: [
                          TextSpan(
                            text: nextPrayRemaining,
                            style: AppTextStyle.bold16Black,
                          ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          isMuted = !isMuted;
                        });
                      },
                      child: Icon(
                        isMuted
                            ? Icons.volume_off_rounded
                            : Icons.volume_up_rounded,
                        color: AppColors.blackColor,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: context.height * 0.005),
              ],
            ),
          ),
        ],
      ),
    );
  }
}