import 'dart:convert';
import 'dart:math';

import 'package:flutter/services.dart';

import '../constants/app_assets.dart';
import '../constants/app_durations.dart';
import '../dto/dashboard_dto.dart';
import '../enums/activity_status.dart';
import '../models/activity.dart';
import '../models/dashboard_data.dart';
import 'dashboard_repository.dart';

class MockDashboardRepository
    implements DashboardRepository {

  @override
  Future<DashboardData> getDashboard({
    bool simulateFailure = false,
  }) async {
    await Future.delayed(
      AppDurations.mockRepositoryDelay,
    );

    if (simulateFailure) {
      throw StateError(
        'Simulated dashboard failure',
      );
    }

    final jsonString = await rootBundle.loadString(
      AppAssets.dashboardData,
    );

    final json =
        jsonDecode(jsonString) as Map<String, dynamic>;

    final dto = DashboardDto.fromJson(json);

    final activities = generateActivities(dto);

    return dto.toDomain(activities);
  }

  List<Activity> generateActivities(
    DashboardDto dto,
  ) {
    final random = Random(dto.activitySeed);

    final activities = dto.activities
        .map((item) => item.toDomain())
        .toList();

    activities.sort(
      (a, b) => b.timestamp.compareTo(a.timestamp),
    );

    final startDate = activities.isEmpty
        ? DateTime(2026, 12, 16)
        : activities.last.timestamp;

    while (activities.length < dto.activityCount) {
      final index = activities.length;

      activities.add(
        Activity(
          recipient: 'Recipient ${index + 1}',
          initials: 'R',
          timestamp: startDate.subtract(
            Duration(hours: (index + 1) * 6),
          ),
          currency: dto.currency,
          amountInCents: 1000 + random.nextInt(99001),
          status: ActivityStatus.values[
            random.nextInt(
              ActivityStatus.values.length,
            )
          ],
        ),
      );
    }

    return activities
        .take(dto.activityCount)
        .toList();
  }
}