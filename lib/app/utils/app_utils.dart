import 'dart:async';
import 'dart:io';

import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:image_picker/image_picker.dart';
import 'package:oktoast/oktoast.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:stripe_demo/app/utils/constants/rounded_loading_button/rounded_loading_button.dart';
import 'package:stripe_demo/app/utils/helpers/exporter.dart';

class AppUtils {
  Future<void> makePayment(
      {required String publisherKey,
      required String secretKey,
      String? snackMsg,
      Function()? callBack,
      bool isShowToast = true}) async {
    Stripe.publishableKey = publisherKey;
    try {
      //Payment Sheet
      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: secretKey,
          style: ThemeMode.system,
          merchantDisplayName: 'Test',
        ),
      );

      await confirmPayment(
          snackMsg: snackMsg, callBack: callBack, isShowToast: isShowToast);
    } catch (e, s) {
      print('exception:$e$s');
    }
  }

  Future<void> confirmPayment({
    String? snackMsg,
    Function()? callBack,
    bool isShowToast = true,
  }) async {
    try {
      await Stripe.instance.presentPaymentSheet();
      if (callBack != null) callBack();
      if (isShowToast) {
        AppUtils.showToast(
          message: snackMsg ?? 'Payment successfully completed',
        );
      }
    } on StripeException catch (e) {
      if (e.error.code == FailureCode.Canceled) {
        AppUtils.showToast(
          message: "Payment was cancelled.",
          color: Colors.red,
        );
      } else {
        AppUtils.showToast(
          message: e.error.localizedMessage ?? "Stripe payment failed.",
          color: Colors.red,
        );
      }
    } on SocketException {
      AppUtils.showToast(
        message: "No internet during payment. Please try again.",
        color: Colors.red,
      );
    } on TimeoutException {
      AppUtils.showToast(
        message: "Network timeout. Try again.",
        color: Colors.red,
      );
    } catch (e) {
      AppUtils.showToast(
        message: "Unexpected error: $e",
        color: Colors.red,
      );
    }
  }

  static void showToast({
    required String message,
    Color? color,
    Color? textColor,
  }) {
    Fluttertoast.showToast(
      msg: message,
      gravity: ToastGravity.BOTTOM,
      toastLength: Toast.LENGTH_LONG,
      textColor: textColor ?? Colors.white,
      backgroundColor: color ?? Colors.green,
      timeInSecForIosWeb: 3,
    );
  }

  static Future<void> btnError(
      RoundedLoadingButtonController controller) async {
    controller.error();
    await Future.delayed(const Duration(milliseconds: 500));
    controller.reset();
  }

  static Future<void> btnSuccess(
      RoundedLoadingButtonController controller) async {
    controller.success();
    await Future.delayed(const Duration(milliseconds: 500));
    controller.reset();
  }

  static Future<void> btnReset(
      RoundedLoadingButtonController controller) async {
    controller.reset();
  }

  static bool passwordValidator(String contact) {
    String p = r"^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[\W_]).{8,}$";
    RegExp regExp = RegExp(p);
    if (regExp.hasMatch(contact)) {
      return true;
    }
    return false;
  }

  static Future<void> showSuccessToast(
    String message,
    BuildContext context,
  ) async {
    showToastWidget(
        AnimatedOpacity(
          duration: const Duration(milliseconds: 300),
          opacity: 1.0,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 1),
              end: Offset.zero,
            ).animate(CurvedAnimation(
              parent: AnimationController(
                vsync: Navigator.of(context),
                duration: const Duration(milliseconds: 300),
              )..forward(),
              curve: Curves.easeOut,
            )),
            child: Padding(
              padding: EdgeInsets.only(
                  bottom: AppUtils.getBottomPadding(context) + 45,
                  left: 20,
                  right: 20),
              child: DecoratedBox(
                decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  child: Text(
                    message,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white, fontSize: 13),
                  ),
                ),
              ),
            ),
          ),
        ),
        duration: const Duration(seconds: 2),
        position: ToastPosition.bottom);
    await Future.delayed(const Duration(seconds: 2));
  }

  static double getBottomPadding(BuildContext context) {
    return (Platform.isAndroid
        ? MediaQuery.of(context).padding.bottom
        : (MediaQuery.of(context).padding.bottom / 2));
  }

  static Future<XFile?> pickImage(
      ImageSource source, BuildContext context) async {
    if (source == ImageSource.camera) {
      try {
        final status = await Permission.camera.status;
        if (status.isGranted) {
          final picker = ImagePicker();
          final image = await picker.pickImage(source: ImageSource.camera);
          if (image != null) {
            // Get.back(result: image.path);
            return image;
          }
        } else if (status.isDenied) {
          final result = await Permission.camera.request();
          if (result.isGranted) {
            final picker = ImagePicker();
            final image = await picker.pickImage(source: ImageSource.camera);
            if (image != null) {
              // Get.back(result: image.path);
              return image;
            }
          }
        } else if (status.isPermanentlyDenied) {
          Get.back();
          commonSnackbarWidget(
            message: 'AppRequiresAccessToYourCameraToTakePhotos',
            onPressed: openAppSettings,
            context: context,
          );
        }
      } on PlatformException catch (e) {
        if (e.code == 'camera_access_denied') {
          Get.back();
          commonSnackbarWidget(
            message: 'AppRequiresAccessToYourCameraToTakePhotos',
            onPressed: openAppSettings,
            context: context,
          );
        }
      }
    } else {
      try {
        if (Platform.isIOS) {
          final status = await Permission.photos.status;
          if (status.isGranted || status.isLimited) {
            final picker = ImagePicker();
            final image = await picker.pickImage(source: ImageSource.gallery);
            if (image != null) {
              // Get.back(result: image.path);
              return image;
            }
          } else if (status.isDenied) {
            final result = await Permission.photos.request();
            if (result.isGranted) {
              final picker = ImagePicker();
              final image = await picker.pickImage(source: ImageSource.gallery);
              if (image != null) {
                // Get.back(result: image.path);
                return image;
              }
            }
          } else if (status.isPermanentlyDenied) {
            Get.back();
            commonSnackbarWidget(
              message:
                  'AppRequiresAccessToYourPhotoLibraryToUploadAndManageYourPhotos',
              onPressed: openAppSettings,
              context: context,
            );
          }
        } else {
          final picker = ImagePicker();
          final image = await picker.pickImage(source: ImageSource.gallery);
          if (image != null) {
            // Get.back(result: image.path);
            return image;
          }
        }
      } on PlatformException catch (e) {
        if (e.code == 'photo_access_denied') {
          Get.back();
          commonSnackbarWidget(
            message:
                'AppRequiresAccessToYourPhotoLibraryToUploadAndManageYourPhotos',
            onPressed: openAppSettings,
            context: context,
          );
        }
      }
    }
    return null;
  }

  static void commonSnackbarWidget(
      {required String message,
      required void Function() onPressed,
      required BuildContext context}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.grey,
        content: Text(
          message,
          maxLines: 3,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.black,
          ),
        ),
        action: SnackBarAction(
          label: 'Setting',
          onPressed: onPressed,
          textColor: Colors.blue,
        ),
      ),
    );
  }
}
