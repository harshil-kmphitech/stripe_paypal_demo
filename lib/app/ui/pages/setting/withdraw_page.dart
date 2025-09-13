import 'package:stripe_demo/app/controllers/setting_controller.dart';
import 'package:stripe_demo/app/ui/widgets/custom_textfields.dart';
import 'package:stripe_demo/app/utils/constants/rounded_loading_button/rounded_loading_button.dart';
import 'package:stripe_demo/app/utils/helpers/exporter.dart';
import 'package:stripe_demo/app/utils/helpers/getItHook/getit_hook.dart';
import 'package:stripe_demo/app/utils/helpers/validations/validations.dart';

class WithdrawPage extends GetItHook<SettingController> {
  const WithdrawPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text('Withdraw'),
      ),
      body: Form(
        child: FocusScope(
          child: Builder(builder: (context) {
            return SingleChildScrollView(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextInputField(
                    type: InputType.decimalDigits,
                    controller: controller.withdrawAmountController,
                    hintLabel: 'Enter Amount',
                    textInputAction: TextInputAction.done,
                    validator: (value) =>
                        AppValidations.amountValidation(value, 'Enter Amount'),
                    // prefixIcon: TextfieldIconWidget(
                    //   imagePath: Assets.svg.withdrawAmount,
                    // ),
                    context: context,
                  ),
                  SizedBox(height: 20),
                  Builder(builder: (context) {
                    return RoundedLoadingButton(
                      controller: controller.withdrawBtnCtr,
                      width: 200,
                      height: 56,
                      successColor: Colors.green,
                      color: Colors.blue,
                      onPressed: () {
                        controller.withdraw(context);
                      },
                      child: Text('Withdraw',
                          style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: Colors.white)),
                    );
                  }),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }

  @override
  bool get canDisposeController => false;

  @override
  void onInit() {
    controller.code = "1".obs;
    controller.phoneLength = 10.obs;
  }

  @override
  void onDispose() {
    controller.withdrawAmountController.clear();
  }
}
