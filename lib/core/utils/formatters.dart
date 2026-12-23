import 'package:intl/intl.dart';

/// Utilitas format angka, tanggal, dan mata uang IDR Bahasa Indonesia.
class IdFormatters {
  IdFormatters._();

  static final NumberFormat _intFormat = NumberFormat('#,##0', 'id_ID');
  static final NumberFormat _dec1Format = NumberFormat('#,##0.0', 'id_ID');
  static final NumberFormat _idrFormat = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp ',
    decimalDigits: 0,
  );
  static final DateFormat _dateKeyFormat = DateFormat('yyyy-MM-dd');
  static final DateFormat _displayDateFormat =
      DateFormat('EEEE, d MMM yyyy', 'id_ID');
  static final DateFormat _shortDateFormat = DateFormat('d MMM', 'id_ID');
  static final DateFormat _timeFormat = DateFormat('HH:mm', 'id_ID');

  static String integer(int value) => _intFormat.format(value);

  static String decimal1FromX10(int valueX10) =>
      _dec1Format.format(valueX10 / 10.0);

  static String decimal1(double value) => _dec1Format.format(value);

  static String idr(int amount) => _idrFormat.format(amount);

  static String dateKey(DateTime dt) => _dateKeyFormat.format(dt.toLocal());

  static String displayDate(DateTime dt) =>
      _displayDateFormat.format(dt.toLocal());

  static String shortDate(DateTime dt) => _shortDateFormat.format(dt.toLocal());

  static String time(DateTime dt) => _timeFormat.format(dt.toLocal());

  static String formatNullableGramX10(int? valueX10) {
    if (valueX10 == null) return '-';
    return '${decimal1FromX10(valueX10)} g';
  }

  static String formatNullableKcal(int? kcal) {
    if (kcal == null) return '-';
    return '${integer(kcal)} kkal';
  }
}
