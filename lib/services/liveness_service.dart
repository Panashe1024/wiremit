import 'dart:math';

import '../constants/app_durations.dart';
import '../constants/app_strings.dart';
import '../enums/liveness_status.dart';

class LivenessService {
  final bool simulateFailure;

  final List<String> instructions = [
    AppStrings.lookStraight,
    AppStrings.blink,
    AppStrings.turnLeft,
    AppStrings.turnRight,
    AppStrings.smile,
  ];

  int currentIndex = 0;
  int elapsedSeconds = 0;
  int holdingSeconds = 0;

  bool isHolding = false;

  LivenessStatus status = LivenessStatus.inProgress;

  LivenessService({this.simulateFailure = false, Random? random}) {
    instructions.shuffle(random ?? Random());
  }

  int get totalChecks => instructions.length;

  String get currentInstruction => instructions[currentIndex];

  double get progress =>
      holdingSeconds / AppDurations.livenessHoldDuration.inSeconds;

  void startHolding() {
    if (status != LivenessStatus.inProgress || isHolding) {
      return;
    }

    isHolding = true;
    holdingSeconds = 0;
  }

  void tick() {
    if (status != LivenessStatus.inProgress) {
      return;
    }

    elapsedSeconds++;

    if (isHolding) {
      holdingSeconds++;

      if (holdingSeconds >= AppDurations.livenessHoldDuration.inSeconds) {
        completeCheck();
        return;
      }
    }

    if (elapsedSeconds >= AppDurations.livenessTimeout.inSeconds) {
      status = LivenessStatus.timedOut;
      isHolding = false;
    }
  }

  void completeCheck() {
    if (status != LivenessStatus.inProgress) {
      return;
    }

    if (simulateFailure) {
      status = LivenessStatus.failed;
      isHolding = false;
      return;
    }

    if (currentIndex == instructions.length - 1) {
      status = LivenessStatus.passed;
      isHolding = false;
      return;
    }

    currentIndex++;
    elapsedSeconds = 0;
    holdingSeconds = 0;
    isHolding = false;
  }
}
