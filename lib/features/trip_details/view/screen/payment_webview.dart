import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:my_travel_kaki_app/utils/components/dialogues/messege_dialog.dart';
import 'package:my_travel_kaki_app/utils/components/routes/routes_const.dart';
import 'package:my_travel_kaki_app/utils/constants/app_svgs.dart';
import 'package:webview_flutter/webview_flutter.dart';

class PaymentWebView extends StatefulWidget {
  final String checkoutUrl;

  const PaymentWebView({
    super.key,
    required this.checkoutUrl,
  });

  @override
  State<PaymentWebView> createState() => _PaymentWebViewState();
}

class _PaymentWebViewState extends State<PaymentWebView> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (url) {
            debugPrint("🌍 Navigating to: $url");

            if (url.endsWith("/success/")) {
              _handlePaymentResult("success");
            } else if (url.endsWith("/fail/")) {
              _handlePaymentResult("fail");
            } else if (url.endsWith("/cancel/")) {
              _handlePaymentResult("cancel");
            }
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.checkoutUrl));
  }

  void _handlePaymentResult(String status) {
    // Check if widget is still mounted before proceeding
    if (!mounted) return;

    if (status == "success") {
      // For success, show dialog first, then navigate when user taps button
      MessegeDialog.congratulationsDialogue(context,
          imageIcon: AppSvgs.congratulation,
          title: "Congratulations!",
          buttonText: "Return to Home",
          message:
              "Your booking has been confirmed successfully. Please check the Schedule section and your email for confirmation.",
          onTap: () {
        // Navigator.of(context).pop(); // Close dialog
        if (mounted) {
          context.goNamed(RouteConstants.bottomNavBar);
        }
      });
    } else if (status == "fail") {
      if (mounted) {
        Navigator.pop(context, status);
        Fluttertoast.showToast(msg: "Payment Failed ❌");
      }
    } else if (status == "cancel") {
      if (mounted) {
        Navigator.pop(context, status);
        Fluttertoast.showToast(msg: "Payment Cancelled ⚠️");
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Complete Payment")),
      body: WebViewWidget(controller: _controller),
    );
  }
}
