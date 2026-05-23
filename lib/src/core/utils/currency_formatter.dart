import 'package:intl/intl.dart';

/// Formats a double amount into Nigerian Naira.
/// e.g. 5200 -> '₦5,200'
String formatNaira(double amount) {
  final format = NumberFormat.currency(symbol: '₦', decimalDigits: 0);
  return format.format(amount);
}
