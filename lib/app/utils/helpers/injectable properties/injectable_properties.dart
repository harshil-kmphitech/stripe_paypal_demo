import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@module
abstract class RegisterModule {
  @singleton
  Dio dio() => Dio(
        BaseOptions(
          sendTimeout: const Duration(minutes: 1),
          receiveTimeout: const Duration(minutes: 1),
          connectTimeout: const Duration(seconds: 20),
          // headers: {
          //   'versioncode': AppConfig.currentBuildVersion,
          //   'devicetype': switch (Platform.operatingSystem) {
          //     'android' => 'android',
          //     'ios' => 'iOS',
          //     _ => 'Other',
          //   },
          // },
        ),
      );

  @preResolve
  Future<SharedPreferences> pref() => SharedPreferences.getInstance();

  // @preResolve
  // Future<FirebaseApp> initializeFireBase() => Firebase.initializeApp(
  //       options: DefaultFirebaseOptions.currentPlatform,
  // );
}
