import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

class PayPalWebView extends StatefulWidget {
  final String approvalUrl;
  final String tokken;
  final String title;
  final String type;
  
  PayPalWebView(
      {required this.approvalUrl ,required this.tokken, required this.title, required this.type});
  @override
  _PayPalWebViewState createState() => _PayPalWebViewState();
}
class _PayPalWebViewState extends State<PayPalWebView> {
  final dio = Dio();

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        appBar: AppBar(
            title: Text("${widget.title}"), automaticallyImplyLeading: false),
        body: InAppWebView(
          initialUrlRequest: URLRequest(
            url: WebUri(widget.approvalUrl), // 👈 use WebUri, not Uri.parse
          ),

          onLoadStart: (controller, url) async {
            final uri = url.toString();
            debugPrint("*********************************************");
            debugPrint("URL: $uri");
            if (uri.contains("appointment/booking-success") ||
                uri.contains("appointment/nurse-booking-success") || uri.contains('doPayment')) {
              final query = Uri.parse(uri).queryParameters;
              final orderId = widget.tokken;
              // final payerId = query["PayerID"];
              if (orderId.isNotEmpty) {
                Navigator.pop(context, orderId);
              } else {
                debugPrint("***Else**************************************");
                Navigator.pop(context);
              }
            } else if (uri.contains("api/stripeSuccess")) {
              final queryParam = Uri.parse(uri).queryParameters;
              Navigator.pop(context, queryParam['session_id']);
            } else if (uri.contains("/api/cancelPayment") ||
                uri.contains("booking-error")) {
              Navigator.pop(context, "cancelled");
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text("Payment Cancelled")));
            }
          },
        ),
      ),
    );
  }
}