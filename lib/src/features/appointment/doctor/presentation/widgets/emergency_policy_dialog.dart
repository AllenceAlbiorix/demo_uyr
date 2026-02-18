// emergency_policy_dialog.dart
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';
import 'package:uyr_doctor/src/shared/domain/models/emergency_policy_response_model.dart';

// This function will now return a Future<bool> which is true if OK was pressed after scrolling.
Future<bool?> showEmergencyPolicyDialog(
    BuildContext context, EmergencyPolicyResponseModel policy) {
  return showDialog<bool>( // Specify the return type of showDialog
    context: context,
    barrierDismissible: false, // Prevent dismissing by tapping outside if policy must be read
    builder: (BuildContext dialogContext) { // Use a different name for dialog's context
      return _EmergencyPolicyDialogContent(policy: policy);
    },
  );
}

class _EmergencyPolicyDialogContent extends StatefulWidget {
  final EmergencyPolicyResponseModel policy;

  const _EmergencyPolicyDialogContent({required this.policy});

  @override
  State<_EmergencyPolicyDialogContent> createState() =>
      _EmergencyPolicyDialogContentState();
}

class _EmergencyPolicyDialogContentState
    extends State<_EmergencyPolicyDialogContent> {
  final ScrollController _scrollController = ScrollController();
  bool _isScrolledToBottom = false;
  bool _okButtonPressed = false; // To ensure we only pop once with true

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_scrollListener);
  }

  void _scrollListener() {
    // Check if scrolled to the bottom (with a small tolerance)
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 50) { // 50 is tolerance
      if (!_isScrolledToBottom) {
        setState(() {
          _isScrolledToBottom = true;
        });
      }
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_scrollListener);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.white,
      title: Text(
        widget.policy.title ?? "Emergency Booking Policy",
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
      insetPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 50.0),
      content: SizedBox( // Give the content a defined height or use Expanded in a Column
        height: MediaQuery.of(context).size.height * 0.6, // Example height
        width: MediaQuery.of(context).size.width * 0.9,   // Example width
        child: SingleChildScrollView(
          controller: _scrollController,
          child: Html(
            data: widget.policy.description ?? "<p>No description available.</p>",
            style: {
              "h4": Style(fontSize: FontSize.large, fontWeight: FontWeight.bold),
              "p": Style(fontSize: FontSize.medium),
              "ul": Style(margin: Margins.only(left: 20)),
              "li": Style(fontSize: FontSize.medium, padding: HtmlPaddings.symmetric(vertical: 2)),
            },
          ),
        ),
      ),
      actions: <Widget>[
        TextButton(
          child: const Text('Cancel'), // Optional: Keep a cancel button
          onPressed: () {
            FocusScope.of(context).unfocus();
            Navigator.of(context).pop(false);
          },
        ),
        TextButton(
          // Enable button only when scrolled to bottom
          onPressed: _isScrolledToBottom && !_okButtonPressed
              ? () {
            FocusScope.of(context).unfocus();
            setState(() {
              _okButtonPressed = true; // Prevent multiple pops if rapid clicks
            });
            Navigator.of(context).pop(true);
          }
              : null, // null onPressed makes the button disabled
          child: const Text('OK'),
        ),
      ],
    );
  }
}
