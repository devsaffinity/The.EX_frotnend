/// Formats catalog prices for display, showing the stored currency code
/// verbatim. Returns a dash when the amount is unknown (never defaults to 0).
class Money {
  Money._();

  static String format(num? amount, String currency) {
    if (amount == null) {
      return '—';
    }
    final double v = amount.toDouble();
    final String s = v == v.roundToDouble()
        ? v.toStringAsFixed(0)
        : v.toStringAsFixed(2);
    final String code = currency.trim().isEmpty ? 'USD' : currency.trim();
    return '$code $s';
  }
}
