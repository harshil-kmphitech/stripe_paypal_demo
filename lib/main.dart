import 'package:oktoast/oktoast.dart';
import 'package:stripe_demo/app/routes/app_pages.dart';
import 'package:stripe_demo/app/routes/app_routes.dart';
import 'package:stripe_demo/app/utils/helpers/exception/exception.dart';
import 'package:stripe_demo/app/utils/helpers/exporter.dart';

final GlobalKey<NavigatorState> navigationState = GlobalKey<NavigatorState>();

void main() {
  configuration(
    myApp: const MyApp(),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return OKToast(
      child: GetMaterialApp(
        title: 'Stripe Demo',
        navigatorKey: navigationState,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        builder: EasyLoading.init(),
        getPages: AppPages.routes,
        initialRoute: AppRoutes.splash,
      ),
    );
  }
}
