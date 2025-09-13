import 'package:stripe_demo/app/routes/app_routes.dart';
import 'package:stripe_demo/app/utils/constants/extensions.dart';
import 'package:stripe_demo/app/utils/helpers/exporter.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      child: Stack(
        children: [],
      ),
    );
  }

  @override
  void initState() {
    Future.delayed(const Duration(seconds: 2), () {
      if ((getIt<SharedPreferences>().getToken != null &&
          getIt<SharedPreferences>().getToken!.isNotEmpty)) {
        Get.offAllNamed(AppRoutes.payment);
      } else {
        Get.offAllNamed(AppRoutes.logIn);
      }
    });
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }
}
