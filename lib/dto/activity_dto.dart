import '../enums/activity_status.dart';
import '../models/activity.dart';

class ActivityDto {
  final String recipient;
  final String initials;
  final String date;
  final String currency;
  final int amountInCents;
  final String status;

  const ActivityDto({
    required this.recipient,
    required this.initials,
    required this.date,
    required this.currency,
    required this.amountInCents,
    required this.status,
  });

  factory ActivityDto.fromJson(
    Map<String, dynamic> json,
  ) {
    return ActivityDto(
      recipient: json['recipient'] as String,
      initials: json['initials'] as String,
      date: json['date'] as String,
      currency: json['currency'] as String,
      amountInCents: json['amountInCents'] as int,
      status: json['status'] as String,
    );
  }

  Activity toDomain() {
    return Activity(
      recipient: recipient,
      initials: initials,
      timestamp: DateTime.parse(date),
      currency: currency,
      amountInCents: amountInCents,
      status: ActivityStatus.values.byName(status),
    );
  }
}