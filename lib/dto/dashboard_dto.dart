import '../models/activity.dart';
import '../models/dashboard_data.dart';
import 'activity_dto.dart';

class DashboardDto {
  final String firstName;
  final String lastName;
  final String initials;
  final String identityStatus;

  final String currency;
  final int balanceInCents;

  final String cardName;
  final String lastFourDigits;
  final String expiryDate;
  final bool isInWallet;

  final int activityCount;
  final int activitySeed;

  final List<ActivityDto> activities;

  const DashboardDto({
    required this.firstName,
    required this.lastName,
    required this.initials,
    required this.identityStatus,
    required this.currency,
    required this.balanceInCents,
    required this.cardName,
    required this.lastFourDigits,
    required this.expiryDate,
    required this.isInWallet,
    required this.activityCount,
    required this.activitySeed,
    required this.activities,
  });

  factory DashboardDto.fromJson(
    Map<String, dynamic> json,
  ) {
    final customer =
        json['customer'] as Map<String, dynamic>;

    final balance =
        json['balance'] as Map<String, dynamic>;

    final card =
        json['card'] as Map<String, dynamic>;

    final activityList =
        json['activities'] as List<dynamic>;

    return DashboardDto(
      firstName: customer['firstName'] as String,
      lastName: customer['lastName'] as String,
      initials: customer['initials'] as String,
      identityStatus: customer['identityStatus'] as String,

      currency: balance['currency'] as String,
      balanceInCents: balance['amountInCents'] as int,

      cardName: card['name'] as String,
      lastFourDigits: card['lastFourDigits'] as String,
      expiryDate: card['expiryDate'] as String,
      isInWallet: card['isInWallet'] as bool,

      activityCount: json['activityCount'] as int,
      activitySeed: json['activitySeed'] as int,

      activities: activityList.map((item) {
        return ActivityDto.fromJson(
          item as Map<String, dynamic>,
        );
      }).toList(),
    );
  }

  DashboardData toDomain(
    List<Activity> activityItems,
  ) {
    return DashboardData(
      firstName: firstName,
      lastName: lastName,
      initials: initials,
      identityStatus: identityStatus,
      currency: currency,
      balanceInCents: balanceInCents,
      cardName: cardName,
      lastFourDigits: lastFourDigits,
      expiryDate: expiryDate,
      isInWallet: isInWallet,
      activities: List.unmodifiable(activityItems),
    );
  }
}