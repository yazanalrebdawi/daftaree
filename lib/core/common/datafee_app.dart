import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:daftare/core/app_manager/app_manager_bloc.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/currency/display_currency.dart';
import 'package:daftare/core/di/service_locator.dart';
import 'package:daftare/core/router/app_router.dart';
import 'package:daftare/core/theme/app_theme.dart';
import 'package:daftare/core/widgets/toast_notification.dart';
import 'package:daftare/features/notifications/data/services/fcm_notification_service.dart';
import 'package:daftare/features/notifications/presentation/bloc/notification_bloc.dart';
import 'package:daftare/features/notifications/presentation/bloc/notification_event.dart';

class DatafeeApp extends StatefulWidget {
  const DatafeeApp._();

  static final DatafeeApp instance = DatafeeApp._();

  @override
  State<DatafeeApp> createState() => _DatafeeAppState();
}

class _DatafeeAppState extends State<DatafeeApp> {
  final GoRouter _router = AppRouter.create(di<AppManagerBloc>());
  final NotificationBloc _notificationBloc = NotificationBloc();

  @override
  void initState() {
    super.initState();
    final fcm = FcmNotificationService.instance;
    fcm.onNotificationReceived = (notification) =>
        _notificationBloc.add(NotificationReceived(notification));
    fcm.onNotificationRoute = _router.go;
    WidgetsBinding.instance
        .addPostFrameCallback((_) => fcm.flushPendingRoute());
  }

  @override
  void dispose() {
    _notificationBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _notificationBloc,
      child: MDToastificationWrapper(
        child: MaterialApp.router(
          debugShowCheckedModeBanner: false,
          title: AppStrings.appName,
          theme: AppTheme.light,
          routerConfig: _router,
          locale: DevicePreview.locale(context),
          // DisplayCurrencyScope sits above the navigator, so bottom sheets
          // (new movement, payment...) see the shown currency too.
          builder: (context, child) => DisplayCurrencyScope(
            controller: di<DisplayCurrencyController>(),
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: DevicePreview.appBuilder(context, child),
            ),
          ),
        ),
      ),
    );
  }
}
