import 'package:flutter/material.dart';
import 'package:weather_app/core/utils/formatters.dart';
import 'package:weather_app/core/utils/weather_condition.dart';
import 'package:weather_app/models/weather.dart';
import 'package:weather_app/widgets/card_header.dart';
import 'package:weather_app/widgets/glass_card.dart';

class HourlyForecastList extends StatelessWidget {
  const HourlyForecastList({super.key, required this.hours});

  final List<HourlyForecast> hours;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.only(top: 16, bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: CardHeader(
              icon: Icons.schedule_rounded,
              label: 'HOURLY FORECAST',
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 100,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              itemCount: hours.length,
              itemBuilder: (_, index) =>
                  _HourItem(hour: hours[index], isNow: index == 0),
            ),
          ),
        ],
      ),
    );
  }
}

class _HourItem extends StatelessWidget {
  const _HourItem({required this.hour, required this.isNow});

  final HourlyForecast hour;
  final bool isNow;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final condition = conditionFor(hour.code, isDay: hour.isDay);
    return SizedBox(
      width: 64,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            isNow ? 'Now' : Formatters.hour(hour.time),
            style: textTheme.labelMedium?.copyWith(
              fontWeight: isNow ? FontWeight.w800 : FontWeight.w500,
            ),
          ),
          const SizedBox(height: 10),
          Icon(condition.icon, size: 28),
          const SizedBox(height: 10),
          Text(Formatters.temp(hour.temperature), style: textTheme.titleMedium),
        ],
      ),
    );
  }
}
