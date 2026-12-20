import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:weather_app/core/theme/app_theme.dart';
import 'package:weather_app/core/utils/formatters.dart';
import 'package:weather_app/core/utils/weather_condition.dart';
import 'package:weather_app/models/weather.dart';
import 'package:weather_app/widgets/card_header.dart';
import 'package:weather_app/widgets/glass_card.dart';

String dayHeroTag(DailyForecast day) =>
    'day-icon-${day.date.millisecondsSinceEpoch}';

class DailyForecastCard extends StatelessWidget {
  const DailyForecastCard({
    super.key,
    required this.days,
    required this.onDayTap,
  });

  final List<DailyForecast> days;
  final ValueChanged<DailyForecast> onDayTap;

  @override
  Widget build(BuildContext context) {
    final weekMin = days.map((day) => day.minTemp).reduce(math.min);
    final weekMax = days.map((day) => day.maxTemp).reduce(math.max);

    return GlassCard(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 6),
      child: Column(
        children: [
          const Align(
            alignment: Alignment.centerLeft,
            child: CardHeader(
              icon: Icons.calendar_month_rounded,
              label: '7-DAY FORECAST',
            ),
          ),
          const SizedBox(height: 4),
          for (var i = 0; i < days.length; i++) ...[
            if (i > 0) const Divider(height: 1, color: AppColors.glassBorder),
            _DayRow(
              day: days[i],
              isToday: i == 0,
              weekMin: weekMin,
              weekMax: weekMax,
              onTap: () => onDayTap(days[i]),
            ),
          ],
        ],
      ),
    );
  }
}

class _DayRow extends StatelessWidget {
  const _DayRow({
    required this.day,
    required this.isToday,
    required this.weekMin,
    required this.weekMax,
    required this.onTap,
  });

  final DailyForecast day;
  final bool isToday;
  final double weekMin;
  final double weekMax;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final condition = conditionFor(day.code);
    final name =
        isToday ? 'Today' : Formatters.weekday(day.date).substring(0, 3);

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            SizedBox(
              width: 52,
              child: Text(name, style: textTheme.titleMedium),
            ),
            Hero(tag: dayHeroTag(day), child: Icon(condition.icon, size: 26)),
            SizedBox(
              width: 44,
              child: Text(
                day.rainChance > 0 ? '${day.rainChance}%' : '',
                textAlign: TextAlign.center,
                style: textTheme.labelMedium?.copyWith(color: AppColors.rain),
              ),
            ),
            SizedBox(
              width: 34,
              child: Text(
                Formatters.temp(day.minTemp),
                textAlign: TextAlign.right,
                style: textTheme.bodyMedium
                    ?.copyWith(color: AppColors.onImageMuted),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: _RangeBar(
                  min: day.minTemp,
                  max: day.maxTemp,
                  weekMin: weekMin,
                  weekMax: weekMax,
                ),
              ),
            ),
            SizedBox(
              width: 34,
              child: Text(
                Formatters.temp(day.maxTemp),
                style: textTheme.titleMedium,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RangeBar extends StatelessWidget {
  const _RangeBar({
    required this.min,
    required this.max,
    required this.weekMin,
    required this.weekMax,
  });

  final double min;
  final double max;
  final double weekMin;
  final double weekMax;

  static const _height = 6.0;

  @override
  Widget build(BuildContext context) {
    final span = weekMax == weekMin ? 1.0 : weekMax - weekMin;
    final start = (min - weekMin) / span;
    final end = (max - weekMin) / span;

    return LayoutBuilder(
      builder: (_, constraints) {
        final width = constraints.maxWidth;
        final barWidth = math.max(width * (end - start), _height);
        final left = math.min(width * start, width - barWidth);
        return SizedBox(
          height: _height,
          child: Stack(
            children: [
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: AppColors.glass,
                    borderRadius: BorderRadius.circular(_height / 2),
                  ),
                ),
              ),
              Positioned(
                left: left,
                width: barWidth,
                top: 0,
                bottom: 0,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppColors.rangeCool, AppColors.rangeWarm],
                    ),
                    borderRadius: BorderRadius.circular(_height / 2),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
