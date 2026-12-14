class PriceFormatter {
  const PriceFormatter._();

  /// Formats a numeric price as USD (e.g. 1599 -> "$1,599", 249.5 -> "$249.50").
  static String format(double amount) {
    final bool isNegative = amount < 0;
    final double absAmount = amount.abs();
    final bool hasDecimals = (absAmount - absAmount.truncateToDouble()).abs() > 0.001;

    final String fixed = hasDecimals
        ? absAmount.toStringAsFixed(2)
        : absAmount.round().toString();

    final List<String> parts = fixed.split('.');
    final String intPart = parts[0];
    final StringBuffer buffer = StringBuffer();

    for (int i = 0; i < intPart.length; i++) {
      final int remaining = intPart.length - i;
      if (i > 0 && remaining % 3 == 0) {
        buffer.write(',');
      }
      buffer.write(intPart[i]);
    }

    final String decimalPart = parts.length > 1 ? '.${parts[1]}' : '';
    final String sign = isNegative ? '-' : '';
    return '$sign\$${buffer.toString()}$decimalPart';
  }
}
