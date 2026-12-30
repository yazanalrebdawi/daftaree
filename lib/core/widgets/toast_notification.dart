import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart' as toast;
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/tokens/duration.dart';

enum ToastificationType {
  error,
  success,
  warning,
}

class MDToastificationWrapper extends toast.ToastificationWrapper {
  const MDToastificationWrapper({super.key, required super.child});
}

class ToastificationUtil {
  static toast.ToastificationItem show({
    required AlignmentGeometry alignment,
    required ToastificationType type,
    required Widget title,
    Widget? description,
    toast.ToastificationAnimationBuilder? animationBuilder,
    Duration? animationDuration,
    Duration? autoCloseDuration,
  }) {
    dismissAll();
    return toast.Toastification().show(
      alignment: alignment,
      type: _mapType(type),
      showIcon: true,
      title: title,
      description: description,
      animationBuilder: animationBuilder,
      animationDuration: animationDuration,
      autoCloseDuration: autoCloseDuration,
    );
  }

  static void error([String? message]) {
    show(
      alignment: Alignment.topCenter,
      type: ToastificationType.error,
      title: Text(message ?? AppStrings.toastSomethingWentWrong),
      autoCloseDuration: UIDuration.toast,
    );
  }

  static void success(String? message) {
    show(
      alignment: Alignment.topCenter,
      type: ToastificationType.success,
      title: Text(message ?? AppStrings.toastSuccess),
      autoCloseDuration: UIDuration.toast,
    );
  }

  static void warning([String? message]) {
    show(
      alignment: Alignment.topCenter,
      type: ToastificationType.warning,
      title: Text(message ?? AppStrings.toastWarning),
      autoCloseDuration: UIDuration.toast,
    );
  }

  static void dismissAll() {
    toast.Toastification().dismissAll();
  }

  static void dismissById(String id, {bool showRemoveAnimation = true}) {
    toast.Toastification()
        .dismissById(id, showRemoveAnimation: showRemoveAnimation);
  }
}

toast.ToastificationType _mapType(ToastificationType type) {
  switch (type) {
    case ToastificationType.error:
      return toast.ToastificationType.error;
    case ToastificationType.success:
      return toast.ToastificationType.success;
    case ToastificationType.warning:
      return toast.ToastificationType.warning;
  }
}
