import '../enums/activity_status.dart';

class Activity {
  final String recipient;
  final String initials;
  final String date;
  final String currency;
  final String amount;
  final ActivityStatus status;

  const Activity({
    required this.recipient,
    required this.initials,
    required this.date,
    required this.currency,
    required this.amount,
    required this.status,
  });
}