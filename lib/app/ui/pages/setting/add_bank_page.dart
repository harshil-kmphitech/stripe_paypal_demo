import 'package:intl/intl.dart';
import 'package:stripe_demo/app/controllers/setting_controller.dart';
import 'package:stripe_demo/app/ui/widgets/common_upload_image_wiget.dart';
import 'package:stripe_demo/app/ui/widgets/country_picker.dart';
import 'package:stripe_demo/app/ui/widgets/custom_textfields.dart';
import 'package:stripe_demo/app/utils/constants/country_state_city_pro/src/country_state_city_picker.dart';
import 'package:stripe_demo/app/utils/constants/rounded_loading_button/rounded_loading_button.dart';
import 'package:stripe_demo/app/utils/helpers/exporter.dart';
import 'package:stripe_demo/app/utils/helpers/getItHook/getit_hook.dart';
import 'package:stripe_demo/app/utils/helpers/validations/validations.dart';

class AddBankPage extends GetItHook<SettingController> {
  const AddBankPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text('Add Bank'),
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
                    type: InputType.text,
                    controller: controller.firstNameController,
                    hintLabel: "Enter First Name",
                    validator: (value) =>
                        AppValidations.commonValidationWithoutEnter(
                            value, "first name"),
                    // prefixIcon: TextfieldIconWidget(
                    //   imagePath: Assets.svg.profile,
                    // ),
                    context: context,
                  ),
                  SizedBox(height: 14),
                  TextInputField(
                    type: InputType.text,
                    controller: controller.lastNameController,
                    hintLabel: "Enter Last Name",
                    validator: (value) =>
                        AppValidations.commonValidationWithoutEnter(
                            value, "last name"),
                    // prefixIcon: TextfieldIconWidget(
                    //   imagePath: Assets.svg.profile,
                    // ),
                    context: context,
                  ),
                  SizedBox(height: 14),
                  TextInputField(
                    type: InputType.email,
                    controller: controller.bankEmailController,
                    hintLabel: "Enter Email",
                    validator: (value) => AppValidations.emailValidation(value),
                    // prefixIcon: TextfieldIconWidget(
                    //   imagePath: Assets.svg.sms,
                    //   imageColor: appColors.primary,
                    // ),
                    context: context,
                  ),
                  SizedBox(height: 14),
                  Obx(() {
                    return TextInputField(
                      type: InputType.digits,
                      hintLabel: "Enter Phone Number",
                      controller: controller.phoneNumberController,
                      maxLength: controller.phoneLength.value,
                      validator: (value) =>
                          AppValidations.phoneNumberValidation(
                              controller.phoneNumberController.text,
                              controller.phoneLength.value),
                      prefixIconConstraints: BoxConstraints.loose(
                        Size(82, 30),
                      ),
                      prefixIcon: CountryPickerSheet(
                        onChange: (val) => controller.changePhone(val),
                        selectedCode: controller.code.value,
                      ),
                      context: context,
                    );
                  }),
                  SizedBox(height: 14),
                  GestureDetector(
                    onTap: () async {
                      DateTime? date = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(1960),
                        lastDate: DateTime.now(),
                      );
                      controller.dateOfBirthController.text =
                          DateFormat('dd-MM-yyyy').format(date!);
                    },
                    child: TextInputField(
                      type: InputType.name,
                      controller: controller.dateOfBirthController,
                      hintLabel: 'Select date of birth',
                      enabled: false,
                      validator: (value) =>
                          AppValidations.commonQuestionRadioValidation(
                              RxString(value ?? ''), 'select date of birth'),
                      // prefixIcon: TextfieldIconWidget(
                      //   imagePath: Assets.svg.booking,
                      //   imageColor: Colors.blue,
                      // ),
                      context: context,
                    ),
                  ),
                  SizedBox(height: 14),
                  TextInputField(
                    type: InputType.text,
                    controller: controller.identityNumberController,
                    hintLabel: 'Enter Identity Number',
                    validator: (value) => AppValidations.validateIdentityNumber(
                        value, 'identity number'),
                    // prefixIcon: TextfieldIconWidget(
                    //   imagePath: Assets.svg.identityNum,
                    // ),
                    context: context,
                  ),
                  SizedBox(height: 14),
                  CountryStateCityPicker(
                    dialogColor: Colors.white,
                    city: controller.cityController,
                    state: controller.stateController,
                    country: controller.countryController,
                  ),
                  SizedBox(height: 14),
                  TextInputField(
                    type: InputType.text,
                    controller: controller.addressController,
                    hintLabel: 'Enter Address',
                    validator: (value) =>
                        AppValidations.commonValidationWithoutEnter(
                            value, 'address'),
                    // prefixIcon: TextfieldIconWidget(
                    //   imagePath: Assets.svg.location,
                    // ),
                    context: context,
                  ),
                  SizedBox(height: 14),
                  TextInputField(
                    type: InputType.text,
                    controller: controller.postalCodeController,
                    hintLabel: 'Enter Postal Code',
                    validator: (value) =>
                        AppValidations.validatePostalCode(value),
                    // prefixIcon: TextfieldIconWidget(
                    //   imagePath: Assets.svg.passwordCheck,
                    // ),
                    context: context,
                  ),
                  SizedBox(height: 14),
                  TextInputField(
                    type: InputType.digits,
                    controller: controller.bankAccountNumberController,
                    hintLabel: 'Enter Bank Account Number',
                    validator: (value) =>
                        AppValidations.validateBankAccountNumber(value),
                    // prefixIcon: TextfieldIconWidget(
                    //   imagePath: Assets.svg.bank,
                    //   imageColor: appColors.primary,
                    // ),
                    context: context,
                  ),
                  SizedBox(height: 14),
                  TextInputField(
                    type: InputType.text,
                    controller: controller.routingNumberController,
                    hintLabel: 'Enter Routing Number',
                    validator: (value) => AppValidations.validateRoutingNumber(
                      value,
                    ),
                    // prefixIcon: TextfieldIconWidget(
                    //   imagePath: Assets.svg.hashtag,
                    // ),
                    textInputAction: TextInputAction.done,
                    context: context,
                  ),
                  SizedBox(height: 14),
                  Text(
                    'Identity Image',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 10),
                  FormField(validator: (value) {
                    if (controller.frontImage.value.isEmpty) {
                      return "Please select front image";
                    }
                    return null;
                  }, builder: (field) {
                    return Obx(() {
                      final frontImage = controller.frontImage;
                      return CommonAnimatedUploadImageWidget(
                          childWidget: frontImage.isEmpty
                              ? Column(
                                  key: const ValueKey('uploadWidget'),
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CommonUploadImageWidget(
                                        onTap: () => controller.uploadPhoto(
                                            context, ImageTitleType.front),
                                        height: 94,
                                        image: 'Assets.svg.galleryAdd',
                                        title: 'Front Image',
                                        borderColor: (field.hasError &&
                                                frontImage.isEmpty)
                                            ? Colors.red
                                            : Colors.grey),
                                    if (field.hasError && frontImage.isEmpty)
                                      Text(
                                        field.errorText ?? '',
                                        style: TextStyle(
                                          color: Colors.red,
                                        ),
                                      )
                                  ],
                                )
                              : Align(
                                  alignment: Alignment.centerLeft,
                                  child: UploadImageWidget(
                                      key: const ValueKey('imageWidget'),
                                      onClose: () {
                                        controller.frontImage.value = '';
                                      },
                                      imagePath: frontImage.value)));
                    });
                  }),
                  SizedBox(height: 14),
                  Obx(() {
                    final backImage = controller.backImage;
                    return CommonAnimatedUploadImageWidget(
                        childWidget: backImage.isEmpty
                            ? CommonUploadImageWidget(
                                key: const ValueKey('uploadWidget'),
                                onTap: () => controller.uploadPhoto(
                                    context, ImageTitleType.back),
                                height: 94,
                                image: 'Assets.svg.galleryAdd',
                                title: 'Back Image (Optional)',
                                borderColor: Colors.grey)
                            : Align(
                                alignment: Alignment.centerLeft,
                                child: UploadImageWidget(
                                    key: const ValueKey('imageWidget'),
                                    onClose: () {
                                      controller.backImage.value = '';
                                    },
                                    imagePath: backImage.value)));
                  }),
                  SizedBox(height: 20),
                  Builder(builder: (context) {
                    return RoundedLoadingButton(
                      controller: controller.addBankBtnCtr,
                      width: 200,
                      height: 56,
                      successColor: Colors.green,
                      color: Colors.blue,
                      onPressed: () {
                        controller.addBankDetails(context);
                      },
                      child: Text('Add Bank',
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
    controller.firstNameController.clear();
    controller.lastNameController.clear();
    controller.bankEmailController.clear();
    controller.dateOfBirthController.clear();
    controller.identityNumberController.clear();
    controller.cityController.clear();
    controller.countryController.clear();
    controller.addressController.clear();
    controller.postalCodeController.clear();
    controller.stateController.clear();
    controller.externalAccountCurrencyController.clear();
    controller.bankAccountNumberController.clear();
    controller.routingNumberController.clear();
    controller.externalAccountCountryController.clear();
    controller.phoneNumberController.clear();
    controller.frontImage = RxString('');
    controller.backImage = RxString('');
    controller.isCameraSelected = false.obs;
  }
}
