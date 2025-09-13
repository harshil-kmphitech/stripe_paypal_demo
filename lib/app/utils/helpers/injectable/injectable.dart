import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dio_smart_retry/dio_smart_retry.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart' as i;
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:stripe_demo/app/utils/helpers/Interceptor/token_interceptor.dart';
import 'package:stripe_demo/app/utils/helpers/exporter.dart';
import 'package:stripe_demo/app/utils/helpers/injectable/injectable.config.dart';

final getIt = GetIt.instance;

@i.injectableInit
void configuration({required Widget myApp}) {
  if (kDebugMode) {
    _init(myApp);
    return;
  }

  runZonedGuarded(
    () {
      _init(myApp);
    },
    (error, stackTrace) {
      // FirebaseCrashlytics.instance
      //   .recordError(error, stackTrace, fatal: true);
    },
    zoneSpecification: ZoneSpecification(
      handleUncaughtError: (Zone zone, ZoneDelegate delegate, Zone parent,
          Object error, StackTrace stackTrace) {
        // FirebaseCrashlytics.instance
        //     .recordError(error, stackTrace, fatal: true);
      },
    ),
  );
}

Future<void> _init(Widget myApp) async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  await getIt.init();
  Loading().configLoading();
  // await FirebaseCrashlytics.instance
  //     .setCrashlyticsCollectionEnabled(!kDebugMode);
  // FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
  // PlatformDispatcher.instance.onError = (error, stack) {
  //   FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
  //   return true;
  // };

  if (kDebugMode) {
    getIt<Dio>().interceptors.add(
          PrettyDioLogger(
            requestBody: true,
            requestHeader: true,
          ),
        );
  }

  Loading().configLoading();

  getIt<Dio>().interceptors
    ..add(RefreshTokenInterceptor())
    ..add(RetryInterceptor(dio: getIt<Dio>()));
  HttpOverrides.global = MyHttpOverrides();
  runApp(myApp);
}

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}
