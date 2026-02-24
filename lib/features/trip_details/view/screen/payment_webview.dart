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
  bool _isLoading = true; // 👈 Add loading state

  @override
  void initState() {
    super.initState();

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (url) {
            setState(() => _isLoading = true);
            debugPrint("🌍 Navigating to: $url");

            final uri = Uri.tryParse(url);
            final forceParam = uri?.queryParameters['force'];

            if (url.endsWith("/success/") || forceParam == "success") {
              _handlePaymentResult("success");
            } else if (url.endsWith("/fail/") || forceParam == "fail") {
              _handlePaymentResult("fail");
            } else if (url.endsWith("/cancel/") || forceParam == "cancel") {
              _handlePaymentResult("cancel");
            }
          },
          onPageFinished: (url) {
            setState(() => _isLoading = false);
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.checkoutUrl));
  }

  void _handlePaymentResult(String status) {
    if (!mounted) return;

    if (status == "success") {
      MessegeDialog.congratulationsDialogue(
        context,
        imageIcon: AppSvgs.congratulation,
        title: "Congratulations!",
        buttonText: "Return to Home",
        message:
            "Your booking has been submitted successfully. The agent will review it and either confirm or cancel the booking. You will receive an email notification once the status is updated.",
        onTap: () {
          if (mounted) {
            context.goNamed(RouteConstants.bottomNavBar);
          }
        },
      );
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
      body: Stack(
        children: [
          WebViewWidget(controller: _controller),
          if (_isLoading)
            const Center(
              child: CircularProgressIndicator(),
            ),
        ],
      ),
    );
  }
}
