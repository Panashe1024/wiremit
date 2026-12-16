import '../utils/formatters.dart';
import 'activity.dart';

class DashboardData {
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

  final List<Activity> activities;

  const DashboardData({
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
    required this.activities,
  });

  String get balance {
    return Formatters.amount(balanceInCents);
  }

  String get fullName {
    return '$firstName $lastName';
  }
}