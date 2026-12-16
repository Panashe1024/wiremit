class Formatters {
  static String amount(int amountInCents) {
    final absolute = amountInCents.abs();

    final whole = (absolute ~/ 100).toString();

    final decimal = (absolute % 100)
        .toString()
        .padLeft(2, '0');

    final formatted = whole.replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (match) => ',',
    );

    final sign = amountInCents < 0 ? '-' : '';

    return '$sign$formatted.$decimal';
  }

  static String date(DateTime value) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr',
      'May', 'Jun', 'Jul', 'Aug',
      'Sep', 'Oct', 'Nov', 'Dec',
    ];

    final month = months[value.month - 1];

    final hour = value.hour
        .toString()
        .padLeft(2, '0');

    final minute = value.minute
        .toString()
        .padLeft(2, '0');

    return '${value.day} $month, $hour:$minute';
  }
}