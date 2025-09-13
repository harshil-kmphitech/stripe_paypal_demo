import 'package:stripe_demo/app/controllers/auth_controller.dart';
import 'package:stripe_demo/app/routes/app_routes.dart';
import 'package:stripe_demo/app/utils/constants/rounded_loading_button/rounded_loading_button.dart';
import 'package:stripe_demo/app/utils/helpers/exporter.dart';
import 'package:stripe_demo/app/utils/helpers/getItHook/getit_hook.dart';

class LoginPage extends GetItHook<AuthController> {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: FocusScope(
          child: Form(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 30),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextField(
                      controller: controller.emailController,
                      // readOnly: true,
                      decoration: InputDecoration(
                        hintText: 'Enter Email',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: controller.passController,
                      // readOnly: true,
                      decoration: InputDecoration(
                        hintText: 'Enter Password',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      textInputAction: TextInputAction.done,
                    ),
                    const SizedBox(height: 24),
                    TextButton(
                        onPressed: () {
                          Get.toNamed(AppRoutes.register);
                        },
                        child: Text('Register')),
                    const SizedBox(height: 24),
                    Builder(builder: (context) {
                      return RoundedLoadingButton(
                          controller: controller.loginBtnCtr,
                          text: 'Login',
                          onPressed: () => controller.login(context),
                          child: Text(
                            'Login',
                            style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: Colors.white),
                          ));
                    }),
                  ],
                ),
              ),
            ),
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
  void onDispose() {
    controller.emailController.clear();
    controller.passController.clear();
  }
}
