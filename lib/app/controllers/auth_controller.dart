import 'package:injectable/injectable.dart' as i;
import 'package:stripe_demo/app/data/services/paymentService/payment_service.dart';
import 'package:stripe_demo/app/routes/app_routes.dart';
import 'package:stripe_demo/app/utils/app_utils.dart';
import 'package:stripe_demo/app/utils/constants/extensions.dart';
import 'package:stripe_demo/app/utils/constants/rounded_loading_button/rounded_loading_button.dart';
import 'package:stripe_demo/app/utils/helpers/exception/exception.dart';
import 'package:stripe_demo/app/utils/helpers/exporter.dart';

@i.lazySingleton
@i.injectable
class AuthController extends GetxController {
  AuthController() {
    onInit();
  }
  final loginBtnCtr = RoundedLoadingButtonController();
  final registerBtnCtr = RoundedLoadingButtonController();
  final emailController = TextEditingController();
  final passController = TextEditingController();
  final nameController = TextEditingController();
  final registerEmailController = TextEditingController();
  final registerPassController = TextEditingController();

  Future<void> login(BuildContext context) async {
    if (!Form.of(context).validate()) {
      AppUtils.btnReset(loginBtnCtr);
      return;
    }
    await getIt<PaymentService>()
        .login(
      email: emailController.text.trim(),
      pass: passController.text.trim(),
    )
        .handler(
      null,
      isLoading: false,
      onSuccess: (value) async {
        if (value.isSuccess) {
          getIt<SharedPreferences>().setToken = value.data.token;
          await AppUtils.btnSuccess(loginBtnCtr);
          AppUtils.showSuccessToast(
            value.message,
            context,
          );
          Get.offAllNamed(AppRoutes.payment);
        }
      },
      onFailed: (value) async {
        await AppUtils.btnError(loginBtnCtr);
        value.showToast();
      },
    );
  }

  Future<void> register(BuildContext context) async {
    'register ${Form.of(context).validate()}'.log;
    if (!Form.of(context).validate()) {
      AppUtils.btnReset(registerBtnCtr);
      return;
    }
    await getIt<PaymentService>()
        .register(
      name: nameController.text.trim(),
      email: registerEmailController.text.trim(),
      pass: registerPassController.text.trim(),
    )
        .handler(
      null,
      isLoading: false,
      onSuccess: (value) async {
        if (value.isSuccess) {
          getIt<SharedPreferences>().setToken = value.data.token;
          await AppUtils.btnSuccess(registerBtnCtr);
          AppUtils.showSuccessToast(
            value.message,
            context,
          );
          Get.offAllNamed(AppRoutes.payment);
        }
      },
      onFailed: (value) async {
        await AppUtils.btnError(registerBtnCtr);
        value.showToast();
      },
    );
  }

  @override
  @i.disposeMethod
  void dispose() {
    super.dispose();
  }
}
