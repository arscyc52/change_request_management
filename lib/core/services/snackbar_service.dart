import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_framework/responsive_framework.dart';
import '../theme/colors.dart';

class SnackbarService {
  final breakpoint = ResponsiveBreakpoints.of(Get.context!);

  static void showSuccess(String message) {
    _show(message, AppColors.success, AppColors.black);
  }

  static void showError(String message) {
    _show(message, AppColors.error, AppColors.white);
  }

  static void showInfo(String message) {
    _show(message, AppColors.primary, AppColors.white);
  }

  static void showWarning(String message) {
    _show(message, AppColors.warning, AppColors.black);
  }

  static void _show(String message, Color bg, Color fg) {
    ScaffoldMessenger.of(Get.context!).showSnackBar(
      SnackBar(
        content: Text(message, style: TextStyle(color: fg)),
        backgroundColor: bg,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 3),
        width: ResponsiveBreakpoints.of(Get.context!).isDesktop
            ? MediaQuery.sizeOf(Get.context!).width * 0.3
            : MediaQuery.sizeOf(Get.context!).width * 0.5,
      ),
    );
  }
}
