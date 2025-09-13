import 'package:stripe_demo/app/controllers/auth_controller.dart';
import 'package:stripe_demo/app/utils/constants/rounded_loading_button/rounded_loading_button.dart';
import 'package:stripe_demo/app/utils/helpers/exporter.dart';
import 'package:stripe_demo/app/utils/helpers/getItHook/getit_hook.dart';
import 'package:stripe_demo/app/utils/helpers/validations/validations.dart';

class RegisterPage extends GetItHook<AuthController> {
  const RegisterPage({super.key});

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
                    TextFormField(
                      controller: controller.nameController,
                      // readOnly: true,
                      validator: (value) =>
                          AppValidations.commonValidationWithoutEnter(
                              value, 'First Name'),
                      decoration: InputDecoration(
                        hintText: 'Enter First Name',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: controller.registerEmailController,
                      // readOnly: true,
                      validator: (value) => AppValidations.emailValidation(
                        value,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Enter Email',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: controller.registerPassController,
                      // readOnly: true,
                      validator: (value) => AppValidations.passwordValidation(
                        value,
                      ),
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
                          Get.back();
                        },
                        child: Text('Login')),
                    const SizedBox(height: 24),
                    Builder(builder: (context) {
                      return RoundedLoadingButton(
                          controller: controller.registerBtnCtr,
                          text: 'Register',
                          onPressed: () => controller.register(context),
                          child: Text(
                            'Register',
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
    controller.registerEmailController.clear();
    controller.registerPassController.clear();
    controller.nameController.clear();
  }
}
