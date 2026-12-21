import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:daftare/core/bootstrap/firebase_bootstrap_step.dart';
import 'package:daftare/core/di/service_locator.dart';

abstract final class AppBootstrap {
  static Future<void> init() async {
    WidgetsFlutterBinding.ensureInitialized();
    await SystemChrome.setPreferredOrientations(
        const [DeviceOrientation.portraitUp]);
    await initDependencyInjection();
    await FirebaseBootstrapStep.run();
  }
}
