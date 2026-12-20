abstract final class Formatters {
  static const _weekdays = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  static const _months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  static String temp(double value) => '${value.round()}°';

  static String weekday(DateTime date) => _weekdays[date.weekday - 1];

  static String shortDate(DateTime date) =>
      '${date.day} ${_months[date.month - 1]}';

  static String hour(DateTime date) => '${_hour12(date)} ${_period(date)}';

  static String time(DateTime date) {
    final minutes = date.minute.toString().padLeft(2, '0');    // Pad minutes with leading zero if necessary
    return '${_hour12(date)}:$minutes ${_period(date)}';       // "5" becomes "05" if minutes is less than 10
  }

  static int _hour12(DateTime date) => date.hour % 12 == 0 ? 12 : date.hour % 12;

  static String _period(DateTime date) => date.hour < 12 ? 'AM' : 'PM';
}
