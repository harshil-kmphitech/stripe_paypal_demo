import 'package:stripe_demo/app/routes/app_routes.dart';
import 'package:stripe_demo/app/ui/pages/auth/login_page.dart';
import 'package:stripe_demo/app/ui/pages/auth/register_page.dart';
import 'package:stripe_demo/app/ui/pages/payment/payment_page.dart';
import 'package:stripe_demo/app/ui/pages/setting/add_bank_page.dart';
import 'package:stripe_demo/app/ui/pages/setting/setting_page.dart';
import 'package:stripe_demo/app/ui/pages/setting/withdraw_page.dart';
import 'package:stripe_demo/app/ui/pages/splash/splash_page.dart';
import 'package:stripe_demo/app/utils/helpers/exporter.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashPage(),
    ),
    GetPage(
      name: AppRoutes.logIn,
      page: () => const LoginPage(),
    ),
    GetPage(
      name: AppRoutes.payment,
      page: () => const PaymentPage(),
    ),
    GetPage(
      name: AppRoutes.addBank,
      page: () => const AddBankPage(),
    ),
    GetPage(
      name: AppRoutes.setting,
      page: () => const SettingPage(),
    ),
    GetPage(
      name: AppRoutes.withdraw,
      page: () => const WithdrawPage(),
    ),
    GetPage(
      name: AppRoutes.register,
      page: () => const RegisterPage(),
    ),
  ];
}
