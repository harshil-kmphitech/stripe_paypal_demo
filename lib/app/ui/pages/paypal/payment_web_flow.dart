import 'dart:developer';

import 'package:stripe_demo/app/global/app_config.dart';
import 'package:stripe_demo/app/utils/app_utils.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../utils/helpers/exporter.dart';

class PaymentWebFlow extends StatefulWidget {
  const PaymentWebFlow({super.key, required this.url});
  final String url;

  @override
  State<PaymentWebFlow> createState() => _PaymentWebFlowState();
}

class _PaymentWebFlowState extends State<PaymentWebFlow> {
  @override
  void initState() {
    super.initState();
    Loading.show();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: WebViewWidget(
          controller: WebViewController()
            ..setJavaScriptMode(JavaScriptMode.unrestricted)
            ..setBackgroundColor(const Color(0xFFFFFFFF))
            ..setNavigationDelegate(
              NavigationDelegate(
                onProgress: (int progress) {
                  log('------onprogress=$progress');
                  // progress >= 100 ? Loading.dismiss() : Loading.show();
                },
                onPageStarted: (String url) {
                  log('-----onPageStarted=$url');
                  if (url.startsWith('${AppConfig.baseUrl}paypal/success')) {
                    Get.back();
                    AppUtils.showToast(
                      message: 'Payment successfully completed',
                    );
                  } else if (url
                      .startsWith('${AppConfig.baseUrl}paypal/cancel')) {
                    AppUtils.showToast(
                      message: 'Payment failed',
                      color: Colors.red,
                    );
                  }
                },
                onPageFinished: (String url) {
                  Loading.dismiss();
                  log('-----onPageFinished=$url');
                },
                onHttpError: (HttpResponseError error) {
                  log('-----onHttpError=${error.response?.statusCode}');
                },
                onWebResourceError: (WebResourceError error) {
                  log('-----onWebResourceError=$error');
                },
                onNavigationRequest: (NavigationRequest request) {
                  log('-----onNavigationRequest=$request');

                  return NavigationDecision.navigate;
                },
              ),
            )
            ..loadRequest(
              Uri.parse(widget.url),
            ),
        ),
      ),
    );
  }
}
