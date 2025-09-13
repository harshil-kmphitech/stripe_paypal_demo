import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:injectable/injectable.dart' as i;
import 'package:stripe_demo/app/data/services/paymentService/payment_service.dart';
import 'package:stripe_demo/app/ui/widgets/country_picker.dart';
import 'package:stripe_demo/app/ui/widgets/select_image_sheet.dart';
import 'package:stripe_demo/app/utils/app_utils.dart';
import 'package:stripe_demo/app/utils/constants/rounded_loading_button/rounded_loading_button.dart';
import 'package:stripe_demo/app/utils/helpers/exception/exception.dart';
import 'package:stripe_demo/app/utils/helpers/exporter.dart';

@i.lazySingleton
@i.injectable
class SettingController extends GetxController {
  SettingController() {
    onInit();
  }
  final withdrawAmountController = TextEditingController();
  RxBool isCameraSelected = false.obs;

  /// create edit advertisement
  bool isCreateAdvertisement = true;
  final titleController = TextEditingController();
  final emailController = TextEditingController();
  final discountController = TextEditingController();
  final targetCityController = TextEditingController();
  final startDateController = TextEditingController();
  final endDateController = TextEditingController();
  final descriptionController = TextEditingController();
  Rx<String> adsImage = RxString('');
  List<String> categories = [
    'Cleaning Help',
    'Appliance Repair',
    'Plumbing',
    'Electrician',
    'Custom Closets',
  ];
  RxList<String> selectedCategories = RxList();

  //////my wallet
  final myWalletScrollController = ScrollController();

  /////add a bank
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final bankEmailController = TextEditingController();
  final dateOfBirthController = TextEditingController();
  final identityNumberController = TextEditingController();
  final cityController = TextEditingController();
  final countryController = TextEditingController();
  final addressController = TextEditingController();
  final postalCodeController = TextEditingController();
  final stateController = TextEditingController();
  final externalAccountCurrencyController = TextEditingController();
  final bankAccountNumberController = TextEditingController();
  final routingNumberController = TextEditingController();
  final externalAccountCountryController = TextEditingController();
  final phoneNumberController = TextEditingController();
  Rx<String> frontImage = RxString('');
  Rx<String> backImage = RxString('');

  RxString code = "1".obs;
  RxInt phoneLength = 10.obs;
  RxString countryFlag = "US".obs;

  void changePhone(CountryCodeData data) {
    code.value = data.dialCode;
    phoneLength.value = data.phoneLength;
    'datacodeeeee ${data.code}'.log;
    countryFlag.value = data.code;
  }

  void uploadPhoto(BuildContext context, ImageTitleType imageTitleType) {
    Get.bottomSheet(UploadImageSheet(
      onCameraPressed: () {
        isCameraSelected.value = true;
        onSelectImage(ImageSource.camera, context, imageTitleType);
      },
      onGalleryPressed: () {
        isCameraSelected.value = false;
        onSelectImage(ImageSource.gallery, context, imageTitleType);
      },
      isCameraSelected: isCameraSelected,
    ));
  }

  Future<void> onSelectImage(ImageSource source, BuildContext context,
      ImageTitleType imageTitleType) async {
    final file = await AppUtils.pickImage(source, context);
    if (file != null) {
      if (imageTitleType == ImageTitleType.back) {
        backImage.value = file.path;
      } else if (imageTitleType == ImageTitleType.front) {
        frontImage.value = file.path;
      }
    }
    Get.back();
  }

  final addBankBtnCtr = RoundedLoadingButtonController();
  final withdrawBtnCtr = RoundedLoadingButtonController();

  Future<void> addBankDetails(BuildContext context) async {
    if (!Form.of(context).validate()) {
      AppUtils.btnReset(addBankBtnCtr);
      return;
    }
    await getIt<PaymentService>()
        .addBankDetails(
      fname: firstNameController.text,
      lname: lastNameController.text,
      phone: phoneNumberController.text,
      iso: "+${code.value}",
      countryFlag: countryFlag.value,
      email: bankEmailController.text,
      bdate: dateOfBirthController.text.split('-')[0],
      bmonth: dateOfBirthController.text.split('-')[1],
      byear: dateOfBirthController.text.split('-')[2],
      identityNumber: identityNumberController.text,
      address: addressController.text,
      city: cityController.text,
      state: stateController.text,
      country: countryController.text,
      bankAccountNumber: bankAccountNumberController.text,
      pincode: postalCodeController.text,
      routing_number: routingNumberController.text,
      frontImage:
          frontImage.value.isNotEmpty ? File(frontImage.value) : File(''),
      backImage: backImage.value.isNotEmpty ? File(backImage.value) : null,
    )
        .handler(
      null,
      isLoading: false,
      onSuccess: (value) async {
        if (value.isSuccess) {
          await AppUtils.btnSuccess(addBankBtnCtr);
          AppUtils.showSuccessToast(
            value.message,
            context,
          );
          Get.back();
        }
      },
      onFailed: (value) async {
        await AppUtils.btnError(addBankBtnCtr);
        value.showToast();
      },
    );
  }

  Future<void> withdraw(BuildContext context) async {
    if (!Form.of(context).validate()) {
      AppUtils.btnReset(withdrawBtnCtr);
      return;
    }
    await getIt<PaymentService>()
        .paymentWithdraw(
      amount: int.parse(withdrawAmountController.text.trim()),
    )
        .handler(
      null,
      isLoading: false,
      onSuccess: (value) async {
        if (value.isSuccess) {
          await AppUtils.btnSuccess(withdrawBtnCtr);
          AppUtils.showSuccessToast(
            value.message,
            context,
          );
          Get.back();
        }
      },
      onFailed: (value) async {
        await AppUtils.btnError(withdrawBtnCtr);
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

enum ImageTitleType {
  ads,
  front,
  back,
  multiple,
}
