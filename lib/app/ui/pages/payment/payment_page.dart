import 'package:stripe_demo/app/controllers/payment_controller.dart';
import 'package:stripe_demo/app/routes/app_routes.dart';
import 'package:stripe_demo/app/utils/constants/rounded_loading_button/rounded_loading_button.dart';
import 'package:stripe_demo/app/utils/helpers/exporter.dart';
import 'package:stripe_demo/app/utils/helpers/getItHook/getit_hook.dart';

class PaymentPage extends GetItHook<PaymentController> {
  const PaymentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text('Payment'),
        actions: [
          IconButton(
            onPressed: () {
              Get.toNamed(AppRoutes.setting);
            },
            icon: Icon(Icons.settings),
          ),
        ],
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          RoundedLoadingButton(
            controller: controller.createPayPalPaymentBtnCtr,
            // width: 250,
            // height: 56,
            successColor: Colors.green,
            color: Colors.blue,
            onPressed: () {
              controller.createPayPalPaymentLink(context);
            },
            child: Text('Pay Now Paypal',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.white)),
          ),
          SizedBox(height: 20),
          RoundedLoadingButton(
            controller: controller.transferStripePaymentBtnCtr,
            // width: 250,
            // height: 56,
            successColor: Colors.green,
            color: Colors.blue,
            onPressed: () {
              controller.createPaymentLink(context, false);
            },
            child: Text('Stripe pay Instant Transfer',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.white)),
          ),
          SizedBox(height: 20),
          RoundedLoadingButton(
            controller: controller.captureStripePaymentBtnCtr,
            // width: 250,
            // height: 56,
            successColor: Colors.green,
            color: Colors.blue,
            onPressed: () {
              controller.createPaymentLink(context, true);
            },
            child: Text('Stripe pay with hold',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.white)),
          )
        ],
      ),
    );
  }

  @override
  bool get canDisposeController => false;
}
