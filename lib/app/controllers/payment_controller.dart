import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:injectable/injectable.dart' as i;
import 'package:stripe_demo/app/data/services/paymentService/payment_service.dart';
import 'package:stripe_demo/app/ui/pages/paypal/payment_web_flow.dart';
import 'package:stripe_demo/app/utils/app_utils.dart';
import 'package:stripe_demo/app/utils/constants/rounded_loading_button/rounded_loading_button.dart';
import 'package:stripe_demo/app/utils/helpers/exception/exception.dart';
import 'package:stripe_demo/app/utils/helpers/injectable/injectable.dart';

@i.lazySingleton
@i.injectable
class PaymentController extends GetxController {
  PaymentController() {
    onInit();
  }

  final captureStripePaymentBtnCtr = RoundedLoadingButtonController();
  final transferStripePaymentBtnCtr = RoundedLoadingButtonController();
  final createPayPalPaymentBtnCtr = RoundedLoadingButtonController();

  Future<void> createPaymentLink(BuildContext context, bool isHold) async {
    await getIt<PaymentService>()
        .createPaymentLink(
      amount: 100,
      transactionType: isHold ? 'captured' : 'transfer', //transfer, captured
      desc: 'Payment for the Stripe Demo',
    )
        .handler(
      null,
      isLoading: false,
      onSuccess: (value) async {
        if (value.isSuccess) {
          if (isHold) {
            await AppUtils.btnSuccess(captureStripePaymentBtnCtr);
          } else {
            await AppUtils.btnSuccess(transferStripePaymentBtnCtr);
          }
          // AppUtils.showSuccessToast(
          //   value.message,
          //   context,
          // );
          AppUtils().makePayment(
            publisherKey: value.data.publicKey ?? '',
            secretKey: value.data.clientSecret ?? '',
            callBack: () {
              // Navigator.pop(context);
            },
          );
        }
      },
      onFailed: (value) async {
        if (isHold) {
          await AppUtils.btnError(captureStripePaymentBtnCtr);
        } else {
          await AppUtils.btnError(transferStripePaymentBtnCtr);
        }
        value.showToast();
      },
    );
  }

  Future<void> createPayPalPaymentLink(BuildContext context) async {
    await getIt<PaymentService>()
        .createPayPalPaymentLink(
      amount: 100,
    )
        .handler(
      null,
      isLoading: false,
      onSuccess: (value) async {
        if (value.isSuccess) {
          await AppUtils.btnSuccess(createPayPalPaymentBtnCtr);
          if (value.data.redirectURL != null) {
            Get.to(() => PaymentWebFlow(
                  url: value.data.redirectURL ?? '',
                ));
          }
        }
      },
      onFailed: (value) async {
        await AppUtils.btnError(createPayPalPaymentBtnCtr);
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
