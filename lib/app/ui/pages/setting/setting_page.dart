import 'package:stripe_demo/app/controllers/setting_controller.dart';
import 'package:stripe_demo/app/routes/app_routes.dart';
import 'package:stripe_demo/app/utils/helpers/exporter.dart';
import 'package:stripe_demo/app/utils/helpers/getItHook/getit_hook.dart';

class SettingPage extends GetItHook<SettingController> {
  const SettingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text('Setting'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            displayNameImageTile(
                context: context,
                title: 'Add bank',
                route: AppRoutes.addBank,
                image: 'Assets.svg.profile',
                value: 'Lincoln Aminoff'),
            SizedBox(height: 20),
            displayNameImageTile(
                context: context,
                title: 'Withdraw',
                route: AppRoutes.withdraw,
                image: 'Assets.svg.profile',
                value: 'Lincoln Aminoff'),
          ],
        ),
      ),
    );
  }

  Widget displayNameImageTile(
      {required BuildContext context,
      required String title,
      required String image,
      required String value,
      required String route,
      bool isShowDivider = true,
      bool isShowToggleSwitch = false}) {
    return GestureDetector(
      onTap: () {
        Get.toNamed(route);
      },
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.grey.shade200,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.grey,
          ),
        ),
      ),
    );
  }

  @override
  bool get canDisposeController => false;

  @override
  void onInit() {}

  @override
  void onDispose() {}
}
