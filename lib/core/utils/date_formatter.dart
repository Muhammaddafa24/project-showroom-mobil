import 'package:intl/intl.dart';

class DateFormatter {
  static final DateFormat _date = DateFormat('dd MMM yyyy', 'id_ID');

  static String format(DateTime? date) {
    if (date == null) return '-';
    return _date.format(date);
  }
}
