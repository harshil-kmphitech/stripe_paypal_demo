// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;
import 'package:stripe_demo/app/controllers/auth_controller.dart' as _i404;
import 'package:stripe_demo/app/controllers/payment_controller.dart' as _i947;
import 'package:stripe_demo/app/controllers/setting_controller.dart' as _i672;
import 'package:stripe_demo/app/data/services/paymentService/payment_service.dart'
    as _i608;
import 'package:stripe_demo/app/data/services/refreshToken/refresh_token_service.dart'
    as _i186;
import 'package:stripe_demo/app/utils/helpers/injectable%20properties/injectable_properties.dart'
    as _i209;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final registerModule = _$RegisterModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => registerModule.pref(),
      preResolve: true,
    );
    gh.singleton<_i361.Dio>(() => registerModule.dio());
    gh.lazySingleton<_i947.PaymentController>(
      () => _i947.PaymentController(),
      dispose: (i) => i.dispose(),
    );
    gh.lazySingleton<_i672.SettingController>(
      () => _i672.SettingController(),
      dispose: (i) => i.dispose(),
    );
    gh.lazySingleton<_i404.AuthController>(
      () => _i404.AuthController(),
      dispose: (i) => i.dispose(),
    );
    gh.lazySingleton<_i186.RefreshTokenService>(
        () => _i186.RefreshTokenService(gh<_i361.Dio>()));
    gh.lazySingleton<_i608.PaymentService>(
        () => _i608.PaymentService(gh<_i361.Dio>()));
    return this;
  }
}

class _$RegisterModule extends _i209.RegisterModule {}
