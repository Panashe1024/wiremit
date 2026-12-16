
import '../enums/activity_status.dart';
import '../utils/formatters.dart';

class Activity {
  final String recipient;
  final String initials;
  final DateTime timestamp;
  final String currency;
  final int amountInCents;
  final ActivityStatus status;

  const Activity({
    required this.recipient,
    required this.initials,
    required this.timestamp,
    required this.currency,
    required this.amountInCents,
    required this.status,
  });

  String get amount {
    return Formatters.amount(amountInCents);
  }

  String get date {
    return Formatters.date(timestamp);
  }
}