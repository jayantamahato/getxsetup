import 'package:intl/intl.dart';

class Formatter {
  static final DateTime _today = DateTime.now();
  //date
  static String date({DateTime? date, String format = 'dd/MM/yyyy'}) {
    DateFormat formatter = DateFormat(format);
    if (date == null) return formatter.format(_today);
    return formatter.format(date);
  }

  static String time({DateTime? date, String format = 'hh:mm a'}) {
    DateFormat formatter = DateFormat(format);
    if (date == null) return formatter.format(_today);
    return formatter.format(date);
  }

  static String dateWithTime({
    DateTime? date,
    String format = 'dd/MM/yyyy hh:mm a',
  }) {
    DateFormat formatter = DateFormat(format);
    if (date == null) return formatter.format(_today);
    return formatter.format(date);
  }

  // double to formatted string
  static String doubleToFormattedString({
    double? value,
    int decimalPlaces = 2,
  }) {
    if (value == null) return '0.00';
    return value.toStringAsFixed(decimalPlaces);
  }

  static String currency({double? value, int decimalPlaces = 2}) {
    if (value == null) return '₹0.00';
    return '₹${value.toStringAsFixed(decimalPlaces)}';
  }

  static String percentage({double? value, int decimalPlaces = 2}) {
    if (value == null) return '0.00%';
    return '${value.toStringAsFixed(decimalPlaces)}%';
  }

  static String timeDuration({int? seconds}) {
    if (seconds == null) return '00:00';
    int hours = seconds ~/ 3600;
    int minutes = (seconds % 3600) ~/ 60;
    int remainingSeconds = seconds % 60;
    return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  static String timeDurationWithSeconds({int? seconds}) {
    if (seconds == null) return '00:00:00';
    int hours = seconds ~/ 3600;
    int minutes = (seconds % 3600) ~/ 60;
    int remainingSeconds = seconds % 60;
    return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }
}
