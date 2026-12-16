import 'dart:async';

import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:wire/enums/camera_status.dart';

import '../../constants/app_colors.dart';
import '../../constants/app_dimensions.dart';
import '../../constants/app_durations.dart';
import '../../constants/app_spacing.dart';
import '../../constants/app_strings.dart';
import '../../enums/liveness_status.dart';
import '../../services/liveness_service.dart';
import 'widgets/camera_frame.dart';

class LivenessScreen extends StatefulWidget {
  const LivenessScreen({super.key});

  @override
  State<LivenessScreen> createState() => _LivenessScreenState();
}

class _LivenessScreenState extends State<LivenessScreen>
    with WidgetsBindingObserver {
  LivenessService? service;
  Timer? timer;

  bool simulateFailure = false;
  CameraController? cameraController;

  CameraStatus cameraStatus = CameraStatus.idle;

  Future<void>? closingCamera;

  bool get canStartCheck {
    return cameraStatus == CameraStatus.ready ||
        cameraStatus == CameraStatus.simulated;
  }

  void startCheck() {
    if (!canStartCheck) return;
    timer?.cancel();

    setState(() {
      service = LivenessService(simulateFailure: simulateFailure);
    });

    timer = Timer.periodic(AppDurations.livenessTick, (_) => updateCheck());
  }

  void updateCheck() {
    final check = service;

    if (!mounted || check == null) {
      return;
    }

    final previousIndex = check.currentIndex;

    setState(() {
      check.tick();
    });

    if (check.currentIndex != previousIndex ||
        check.status == LivenessStatus.passed) {
      HapticFeedback.lightImpact();
    }

    if (check.status != LivenessStatus.inProgress) {
      timer?.cancel();

      unawaited(closeCamera());
    }
  }

  void holdPose() {
    setState(() {
      service?.startHolding();
    });
  }

  void retry() {
    timer?.cancel();

    setState(() {
      service = null;
      simulateFailure = false;
      cameraStatus = CameraStatus.idle;
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);

    timer?.cancel();

    final controller = cameraController;

    cameraController = null;

    if (controller != null) {
      unawaited(controller.dispose());
    }

    super.dispose();
  }

  Widget? cameraPreview() {
    final controller = cameraController;

    if (controller == null || !controller.value.isInitialized) {
      return null;
    }

    return CameraPreview(controller);
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  Future<void> openCamera() async {
    if (cameraStatus == CameraStatus.opening || cameraController != null) {
      return;
    }

    setState(() {
      cameraStatus = CameraStatus.opening;
    });

    CameraController? pendingController;

    try {
      await closingCamera;

      if (!mounted) return;

      if (!kIsWeb) {
        final permission = await Permission.camera.request();

        if (!mounted) return;

        if (permission.isPermanentlyDenied || permission.isRestricted) {
          setState(() {
            cameraStatus = CameraStatus.permanentlyDenied;
          });
          return;
        }

        if (!permission.isGranted) {
          setState(() {
            cameraStatus = CameraStatus.denied;
          });
          return;
        }
      }

      final cameras = await availableCameras();

      if (!mounted) return;

      final frontCameras = cameras.where(
        (camera) => camera.lensDirection == CameraLensDirection.front,
      );

      CameraDescription? selectedCamera;

      if (frontCameras.isNotEmpty) {
        selectedCamera = frontCameras.first;
      } else if (kIsWeb && cameras.isNotEmpty) {
        selectedCamera = cameras.first;
      }

      if (selectedCamera == null) {
        setState(() {
          cameraStatus = CameraStatus.unavailable;
        });
        return;
      }

      pendingController = CameraController(
        selectedCamera,
        ResolutionPreset.medium,
        enableAudio: false,
      );

      await pendingController.initialize();

      if (!mounted) return;

      final lifecycleState = WidgetsBinding.instance.lifecycleState;

      if (lifecycleState != null &&
          lifecycleState != AppLifecycleState.resumed) {
        setState(() {
          cameraStatus = CameraStatus.idle;
        });
        return;
      }

      setState(() {
        cameraController = pendingController;
        cameraStatus = CameraStatus.ready;
      });

      pendingController = null;
    } on CameraException catch (error) {
      if (!mounted) return;

      setState(() {
        switch (error.code) {
          case 'CameraAccessDenied':
          case 'permissionDenied':
            cameraStatus = CameraStatus.denied;
            break;

          case 'CameraAccessDeniedWithoutPrompt':
          case 'CameraAccessRestricted':
            cameraStatus = CameraStatus.permanentlyDenied;
            break;

          default:
            cameraStatus = CameraStatus.unavailable;
        }
      });
    } catch (_) {
      if (!mounted) return;

      setState(() {
        cameraStatus = CameraStatus.unavailable;
      });
    } finally {
      await pendingController?.dispose();
    }
  }

  Widget buildButton(String label, VoidCallback? onPressed) {
    final theme = Theme.of(context);

    return FilledButton(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        minimumSize: const Size(double.infinity, AppDimensions.buttonHeight),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.pillRadius),
        ),
        textStyle: theme.textTheme.labelLarge,
      ),
      child: Text(label),
    );
  }

  Future<void> closeCamera() async {
    final controller = cameraController;

    if (controller == null) return;

    setState(() {
      cameraController = null;
      cameraStatus = CameraStatus.idle;
    });

    final closing = controller.dispose();

    closingCamera = closing;

    try {
      await closing;
    } finally {
      if (identical(closingCamera, closing)) {
        closingCamera = null;
      }
    }
  }

  Widget buildCameraSection() {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CameraFrame(preview: cameraPreview()),

        const SizedBox(height: AppSpacing.lg),

        if (cameraStatus == CameraStatus.idle) ...[
          Text(
            AppStrings.cameraPermissionExplanation,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium,
          ),

          const SizedBox(height: AppSpacing.md),

          buildButton(AppStrings.enableCamera, openCamera),
        ],

        if (cameraStatus == CameraStatus.opening)
          Text(
            AppStrings.openingCamera,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall,
          ),

        if (cameraStatus == CameraStatus.denied) ...[
          Text(
            kIsWeb
                ? AppStrings.browserCameraPermission
                : AppStrings.cameraPermissionDenied,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium,
          ),

          const SizedBox(height: AppSpacing.md),

          buildButton(AppStrings.retryCamera, openCamera),
        ],

        if (cameraStatus == CameraStatus.permanentlyDenied) ...[
          Text(
            kIsWeb
                ? AppStrings.browserCameraPermission
                : AppStrings.cameraPermissionPermanentlyDenied,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium,
          ),

          const SizedBox(height: AppSpacing.md),

          if (!kIsWeb)
            buildButton(AppStrings.openSettings, () async {
              await openAppSettings();
            }),

          TextButton(
            onPressed: openCamera,
            child: const Text(AppStrings.retryCamera),
          ),
        ],

        if (cameraStatus == CameraStatus.unavailable) ...[
          Text(
            AppStrings.cameraUnavailable,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium,
          ),

          const SizedBox(height: AppSpacing.md),

          buildButton(AppStrings.useSimulatedCamera, () {
            setState(() {
              cameraStatus = CameraStatus.simulated;
            });
          }),

          TextButton(
            onPressed: openCamera,
            child: const Text(AppStrings.retryCamera),
          ),
        ],
      ],
    );
  }

  Widget buildIntroduction() {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        buildCameraSection(),

        const SizedBox(height: AppSpacing.xl),

        Text(
          AppStrings.livenessIntroduction,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium,
        ),

        const SizedBox(height: AppSpacing.xl),

        if (kDebugMode)
          SwitchListTile(
            title: const Text(AppStrings.simulateLivenessFailure),
            value: simulateFailure,
            onChanged: (value) {
              setState(() {
                simulateFailure = value;
              });
            },
          ),

        const SizedBox(height: AppSpacing.lg),
        buildButton(AppStrings.startCheck, canStartCheck ? startCheck : null),
      ],
    );
  }

  Widget buildCheck(LivenessService check) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            for (int i = 0; i < check.totalChecks; i++)
              Expanded(
                child: Container(
                  height: AppSpacing.xs,
                  margin: const EdgeInsets.symmetric(horizontal: 2),
                  decoration: BoxDecoration(
                    color: i <= check.currentIndex
                        ? colors.primary
                        : colors.outline,
                    borderRadius: BorderRadius.circular(
                      AppDimensions.pillRadius,
                    ),
                  ),
                ),
              ),
          ],
        ),

        const SizedBox(height: AppSpacing.lg),

        Text(
          '${AppStrings.check} '
          '${check.currentIndex + 1} '
          '${AppStrings.of} ${check.totalChecks}',
          textAlign: TextAlign.center,
          style: theme.textTheme.bodySmall,
        ),

        const SizedBox(height: AppSpacing.lg),

        CameraFrame(preview: cameraPreview()),
        const SizedBox(height: AppSpacing.xl),

        Semantics(
          liveRegion: true,
          child: Text(
            check.currentInstruction,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleLarge,
          ),
        ),

        const SizedBox(height: AppSpacing.sm),

        Text(
          AppStrings.livenessInstructions,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium,
        ),

        const SizedBox(height: AppSpacing.xl),

        LinearProgressIndicator(
          value: check.progress,
          color: colors.primary,
          backgroundColor: colors.surface,
        ),

        const SizedBox(height: AppSpacing.xl),

        buildButton(
          check.isHolding ? AppStrings.holdingPose : AppStrings.holdPose,
          check.isHolding ? null : holdPose,
        ),
      ],
    );
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.inactive ||
        state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden) {
      if (service?.status == LivenessStatus.inProgress) {
        timer?.cancel();

        setState(() {
          service = null;
        });
      }

      unawaited(closeCamera());
    }
  }

  Widget buildFailure(LivenessService check) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: AppSpacing.xxl),

        Icon(Icons.error_outline, size: 80, color: theme.colorScheme.error),

        const SizedBox(height: AppSpacing.xl),

        Text(
          AppStrings.livenessFailed,
          textAlign: TextAlign.center,
          style: theme.textTheme.titleLarge,
        ),

        const SizedBox(height: AppSpacing.md),

        Text(
          check.status == LivenessStatus.timedOut
              ? AppStrings.livenessTimeout
              : AppStrings.livenessFailureMessage,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium,
        ),

        const SizedBox(height: AppSpacing.xxl),

        buildButton(AppStrings.tryAgain, retry),
      ],
    );
  }

  Widget buildSuccess() {
    final theme = Theme.of(context);

    final successColor = theme.brightness == Brightness.dark
        ? AppColors.darkSuccess
        : AppColors.lightSuccess;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: AppSpacing.xxl),

        Icon(Icons.check_circle_outline, color: successColor, size: 80),

        const SizedBox(height: AppSpacing.xl),

        Text(
          AppStrings.livenessCompleted,
          textAlign: TextAlign.center,
          style: theme.textTheme.titleLarge,
        ),

        const SizedBox(height: AppSpacing.md),

        Text(
          AppStrings.livenessSuccessMessage,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium,
        ),

        const SizedBox(height: AppSpacing.xxl),

        buildButton(
          AppStrings.continueText,
          () => Navigator.of(context).pop(true),
        ),
      ],
    );
  }

  Widget buildContent() {
    final check = service;

    if (check == null) {
      return buildIntroduction();
    }

    switch (check.status) {
      case LivenessStatus.inProgress:
        return buildCheck(check);

      case LivenessStatus.passed:
        return buildSuccess();

      case LivenessStatus.failed:
      case LivenessStatus.timedOut:
        return buildFailure(check);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppStrings.livenessCheck,
          style: theme.textTheme.titleLarge,
        ),
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.screenPadding),
          children: [buildContent()],
        ),
      ),
    );
  }
}
