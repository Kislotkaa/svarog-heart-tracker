// ignore: depend_on_referenced_packages
import 'package:intl/intl.dart';
import 'package:svarog_heart_tracker/core/service/intl/intl_cubit.dart';
import 'package:svarog_heart_tracker/locator.dart';

String _dateFormatMonth(DateTime date) {
  return DateFormat('dd MMM', sl<IntlCubit>().state.languageCode).format(date);
}

String _dateFormatYear(DateTime date) {
  return DateFormat('dd MMM yyy', sl<IntlCubit>().state.languageCode).format(date);
}

String? dateFormatDurationSeconds(int? seconds) {
  if (seconds != null) {
    var inHours = (seconds / 3600).toStringAsFixed(0);
    var inMinutes = (seconds / 60).toStringAsFixed(0);
    var inSeconds = seconds % 60;

    if (inHours == '0' && inMinutes == '0') {
      return '$inSeconds сек.';
    } else if (inHours == '0') {
      return '$inMinutes мин. $inSeconds сек.';
    } else {
      return '$inHours ч. $inMinutes мин. $inSeconds сек.';
    }
  } else {
    return null;
  }
}

String? dateFormatDuration(DateTime? start, DateTime? end) {
  if (start != null && end != null) {
    var date = end.difference(start);
    var inHours = (date.inSeconds / 3600).toStringAsFixed(0);
    var inMinutes = (date.inSeconds / 60).toStringAsFixed(0);
    var inSeconds = date.inSeconds % 60;

    if (inHours == '0' && inMinutes == '0') {
      return '$inSeconds сек.';
    } else if (inHours == '0') {
      return '$inMinutes мин. $inSeconds сек.';
    } else {
      return '$inHours ч. $inMinutes мин. $inSeconds сек.';
    }
  } else {
    return null;
  }
}

String dateFormatDefault(DateTime? date) {
  if (date == null) return 'Дата не указана';
  var now = DateTime.now();

  int dateYear = now.year - date.year;
  int dateMonth = now.month - date.month;
  int dateDay = now.day - date.day;
  int dateHour = now.hour - date.hour;
  int dateMinute = now.minute - date.minute;
  int dateSecound = now.second - date.second;

  if (dateYear >= 1) return _dateFormatYear(date);
  if (dateMonth >= 1) return _dateFormatMonth(date);
  if (dateDay >= 1) return '$dateDay д. назад';
  if (dateHour >= 1) return '$dateHour ч. назад';
  if (dateMinute >= 1) return '$dateMinute м. назад';
  if (dateSecound < 30) return 'только что';
  return '$dateSecound с. назад';
}

String getMin(int seconds) {
  return (seconds / 60).toStringAsFixed(1);
}
