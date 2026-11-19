import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:daftare/core/bootstrap/app_bootstrap.dart';
import 'package:daftare/core/common/datafee_app.dart';

const _devicePreviewRequested =
    bool.fromEnvironment('DEVICE_PREVIEW', defaultValue: false);

Future<void> main() async {
  await AppBootstrap.init();
  runApp(
    DevicePreview(
      enabled: !kReleaseMode && _devicePreviewRequested,
      builder: (context) => DatafeeApp.instance,
    ),
  );
}
