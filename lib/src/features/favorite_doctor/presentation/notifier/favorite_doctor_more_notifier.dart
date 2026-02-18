import 'dart:convert';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:phone_form_field/phone_form_field.dart';
import 'package:provider/provider.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:uyr_doctor/main.dart';
import 'package:uyr_doctor/src/core/helper/AppValidations.dart';
import 'package:uyr_doctor/src/core/route/router.gr.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';
import 'package:uyr_doctor/src/features/dashboard/appointment_list/presentation/notifier/appointment_notifier.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/presentation/notifier/checkout_screen_notifier.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/domain/models/confirm_and_pay_request_model.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/domain/models/favorite_doctor_request_model.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/domain/models/payment_type_response_model.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/domain/repositories/abstract_get_favorite_doctor_list_repository.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/presentation/notifier/time_sloat_notifier.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/presentation/pages/pay_pal_web_view.dart';

class FavoriteDoctorMoreNotifier extends ChangeNotifier {
  late final FormGroup form;
  bool _isLoading = false;
  bool _isPaymentLoading = false;
  PaymentTypeResponseModel? response;
  String? errorMessage;
  String? paymentUrl;
  String? accesstokken;
  String _countryCode = "+1";
  String get countryCode => _countryCode;
  bool get isLoading => _isLoading;
  bool get isPaymentLoading => _isPaymentLoading;

  int _selectedDateIndex = -1;
  DateTime? _selectedDate;
  DateTime? _selectedMonth;

  // Getters
  int get selectedDateIndex => _selectedDateIndex;
  DateTime? get selectedDate => _selectedDate;
  DateTime? get selectedMonth => _selectedMonth;

  void selectDate(int index, String dateString) {
    _selectedDateIndex = index;
    _selectedDate = DateTime.parse(dateString);
    _selectedMonth = DateTime.parse(dateString);
    notifyListeners();
  }

  void clearSelection() {
    _selectedDateIndex = -1;
    notifyListeners();
  }

  set isLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void setPaymentLoading(bool value) {
    _isPaymentLoading = value;
    notifyListeners();
  }

  void updateCountryCode(String code) {
    _countryCode = code;
    notifyListeners();
  }

  void selectCustomDate(DateTime date) {
    _selectedDate = date;
    _selectedDateIndex = -1; // -1 signifies no matching index
    notifyListeners();
  }

  final AbstractGetFavoriteDoctorListReository repository =
      sl<AbstractGetFavoriteDoctorListReository>();

  final List<Map<String, dynamic>> paymentMethods = [
    {"name": "iDEAL", "icon": Icons.account_balance},
    {"name": "PayPal", "icon": Icons.payment},
    {"name": "Credit Card", "icon": Icons.credit_card},
  ];

  int _selectedIndex = -1; // -1 means nothing selected yet
  int get selectedIndex => _selectedIndex;

  double baseCharge = 0;
  double convenienceFee = 0;
  double percentageCharge = 0;

  Future<void> selectMethod(int index) async {
    _selectedIndex = index;
    final methodName = paymentMethods[index]["name"] as String;
    switch (methodName) {
      case "iDEAL":
        await PaymentCharge("ideal");
        break;
      case "PayPal":
        await PaymentCharge("paypal");
        break;
      case "Credit Card":
        await PaymentCharge("card");
        break;
    }
  }

  // ✅ Total = baseCharge + convenienceFee
  double get totalAmount => baseCharge + convenienceFee;

  bool isSubmitting = false;
  favoriteDoctorRequestModel? requestModel;

  FavoriteDoctorMoreNotifier() {
    form = FormGroup({
      'First Name': FormControl<String>(validators: [Validators.required]),
      'Last Name': FormControl<String>(validators: [Validators.required]),
      'Email': FormControl<String>(validators: [
        Validators.required,
        Validators.pattern(AppValidations.emailRegex),
      ]),
      'Phone no': FormControl<PhoneNumber>(),
    });
  }
  Future<bool> submitMoreDetailForm(BuildContext context) async {
    if (!form.valid) {
      form.markAllAsTouched();
      return false;
    }

    isSubmitting = true;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 300));

    requestModel = favoriteDoctorRequestModel(
      first_name: form.control('First Name').value,
      last_name: form.control('Last Name').value,
      email: form.control('Email').value,
      phone_number: (form.control('Phone no').value as PhoneNumber).nsn,
    );

    isSubmitting = false;
    notifyListeners();

    return true;
  }

  void clearForm() {
    form.reset();
    form.control('Phone no').value = PhoneNumber(
      isoCode: IsoCode.US, // or your default country
      nsn: '',
    );
    requestModel = null;
    notifyListeners();
  }

  Future<void> PaymentCharge(String paymentType) async {
    setPaymentLoading(true);
    errorMessage = null;
    notifyListeners();

    final result = await repository.paymentType(paymentType: paymentType);

    result.fold(
      (failure) {
        errorMessage = failure.errorMessage;
      },
      (success) {
        response = success;

        final charge = double.tryParse(response!.data?.charge ?? "0.0") ?? 0.0;
        final platformCharge =
            double.tryParse(response!.data?.platformCharge ?? "0.0") ?? 0.0;

        percentageCharge = charge + platformCharge;

        convenienceFee = baseCharge * percentageCharge / 100;

        debugPrint("Base Charge: $baseCharge");
        debugPrint("Percentage Fee: $percentageCharge%");
        debugPrint("Convenience Fee: $convenienceFee");
        debugPrint("Total Amount: $totalAmount");
      },
    );
    setPaymentLoading(false);
    notifyListeners();
  }

  Future<String?> createPaymentIntent() async {
    final secretKey =
        ''; // TODO: Add your Stripe Secret Key here from secure storage

    final response = await http.post(
      Uri.parse('https://api.stripe.com/v1/payment_intents'),
      headers: {
        'Authorization': 'Basic ' + base64Encode(utf8.encode('$secretKey:')),
        'Content-Type': 'application/x-www-form-urlencoded',
      },
      body: {
        'amount': '2000', // 20 EUR (in cents)
        'currency': 'eur',
        'payment_method_types[]': 'ideal',
        'capture_method': 'automatic',
        // Optional: you can send metadata, description here
      },
    );

    if (response.statusCode == 200) {
      final jsonResponse = jsonDecode(response.body);
      // Stripe does not return session_id with PaymentIntent,
      // but you can use paymentIntent.id or store metadata as sessionId if your backend expects it.
      return jsonResponse['client_secret'];
    } else {
      print('Create PaymentIntent error: ${response.body}');
      return null;
    }
  }

  Future<void> callStripeSuccessApi(String paymentIntentId) async {
    final url = Uri.parse(
        'https://dev.uyrdoctors.com/api/stripeSuccess?session_id=$paymentIntentId');

    final response = await http.get(url);
    if (response.statusCode == 200) {
      print('stripeSuccess API called successfully');
    } else {
      print('stripeSuccess API call failed: ${response.statusCode}');
    }
  }

  Future<void> paymentRedirection(
    String paymentType,
    int? patientId,
    int? appointmentId,
    BuildContext context,
    CheckOutNotifier checkOutNotifier,
    FavoriteDoctorMoreNotifier moreDetailNotifier,
    String onValue,
  ) async {
    try {
      if ((onValue.contains('booking-error'))) {
        _isLoading = false;
        stopLoading(moreDetailNotifier, checkOutNotifier);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Payment failed due to an error")),
        );
        return;
      }
      if ((onValue.isNotEmpty) && !onValue.contains("booking-error")) {
        _isLoading = true;
        notifyListeners();
        try {
          final response = await repository.stripeSuccesss(sessionId: onValue!);

          response.fold(
            (failure) {
              errorMessage = failure.errorMessage;
              debugPrint("Payment failed: ${failure.errorMessage}");
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                    content: Text("Payment Failed: ${failure.errorMessage}")),
              );
            },
            (statusCode) {
              debugPrint("✅ Payment Success with statusCode: $statusCode");

              if (statusCode == 200) {
                showAppointmentSuccessDialog(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Payment Successful")),
                );
              } else {
                _isLoading = false;
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                      content: Text("Payment failed with code: $statusCode")),
                );
              }
            },
          );
          stopLoading(moreDetailNotifier, checkOutNotifier);
        } catch (e) {
          stopLoading(moreDetailNotifier, checkOutNotifier);
          debugPrint("Unexpected error in doPayment: $e");
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Payment failed due to an error")),
          );
        } finally {
          _isLoading = false;
          stopLoading(moreDetailNotifier, checkOutNotifier);
        }
      }
    } catch (e) {
      errorMessage = e.toString();
      debugPrint("❌ Exception in confirmAndPay: $e");
      checkOutNotifier.isCheckoutLoading = false;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Payment failed: $errorMessage")),
      );
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> confirmAndPay(
      String paymentType,
      int? patientId,
      int? appointmentId,
      BuildContext context,
      CheckOutNotifier checkOutNotifier,
      FavoriteDoctorMoreNotifier moreDetailNotifier) async {
    // Start full-page loader
    _isLoading = true;
    errorMessage = null;
    String title;
    if (paymentType == "paypal") {
      title = "PayPal Checkout";
    } else if (paymentType == "ideal") {
      title = "Ideal Checkout";
    } else {
      title = "Credit Card Checkout";
    }

    notifyListeners();

    try {
      // Build request model
      final request = ConfirmAndPayRequestModel(
        fname: form.control('First Name').value,
        lname: form.control('Last Name').value,
        email: form.control('Email').value,
        phone: (form.control('Phone no').value as PhoneNumber).international,
        appointmentId: appointmentId,
        paymentType: paymentType,
        patientId: patientId,
        totalAmount: totalAmount.toStringAsFixed(2),
        totalCost: baseCharge.hashCode,
      );
      // Call confirmAndPay API
      final result = await repository.confirmAndPay(requestModel: request);

      await result.fold(
        (failure) async {
          errorMessage = failure.errorMessage;
          debugPrint("ConfirmAndPay failed: ${failure.errorMessage}");
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Payment Failed: ${failure.errorMessage}")),
          );
        },
        (success) async {
          paymentUrl = success.url;
          String? accesstokken = (paymentType == "paypal" &&
                  success.url?.contains("?token=") == true)
              ? success.url?.split("?token=")[1]
              : success.url;

          // Stop loader before opening WebView
          /*   _isLoading = false;*/

          notifyListeners();

          if (paymentType == "ideal" || paymentType == 'card') {
            // await startPayment(context);
            await launchUrl(Uri.parse(paymentUrl!),
                mode: LaunchMode.externalApplication);
            return;
          }

          // Open PayPal WebView
          final onValue = await Navigator.of(context).push<String>(
            MaterialPageRoute(
              builder: (_) => PayPalWebView(
                  title: title,
                  approvalUrl: paymentUrl ?? "",
                  tokken: accesstokken ?? "",
                  type: paymentType),
            ),
          );
          /*   _isLoading = false;*/
          if (paymentType == "paypal") {
            if (onValue != null && onValue.isNotEmpty) {
              _isLoading = true;
              notifyListeners();
              try {
                final response = await repository.doPayment(orderId: onValue);

                response.fold(
                  (failure) {
                    errorMessage = failure.errorMessage;
                    debugPrint("Payment failed: ${failure.errorMessage}");
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                          content:
                              Text("Payment Failed: ${failure.errorMessage}")),
                    );
                  },
                  (statusCode) {
                    debugPrint(
                        "✅ Payment Success with statusCode: $statusCode");

                    if (statusCode == 200) {
                      showAppointmentSuccessDialog(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Payment Successful")),
                      );
                    } else {
                      _isLoading = false;
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                            content:
                                Text("Payment failed with code: $statusCode")),
                      );
                    }
                  },
                );
                stopLoading(moreDetailNotifier, checkOutNotifier);
              } catch (e) {
                stopLoading(moreDetailNotifier, checkOutNotifier);
                debugPrint("Unexpected error in doPayment: $e");
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Payment failed due to an error")),
                );
              } finally {
                // Stop loader after doPayment API finishes
                _isLoading = false;
                stopLoading(moreDetailNotifier, checkOutNotifier);
              }
            }
          } else {
            if ((onValue?.contains('cancelled') ?? false)) {
              _isLoading = false;
              stopLoading(moreDetailNotifier, checkOutNotifier);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Payment failed due to an error")),
              );
              return;
            }
            if (onValue?.isNotEmpty ?? false) {
              onValue;
              _isLoading = true;
              notifyListeners();
              try {
                final response =
                    await repository.stripeSuccesss(sessionId: onValue!);

                response.fold(
                  (failure) {
                    errorMessage = failure.errorMessage;
                    debugPrint("Payment failed: ${failure.errorMessage}");
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                          content:
                              Text("Payment Failed: ${failure.errorMessage}")),
                    );
                  },
                  (statusCode) {
                    debugPrint(
                        "✅ Payment Success with statusCode: $statusCode");

                    if (statusCode == 200) {
                      showAppointmentSuccessDialog(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Payment Successful")),
                      );
                    } else {
                      _isLoading = false;
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                            content:
                                Text("Payment failed with code: $statusCode")),
                      );
                    }
                  },
                );
                stopLoading(moreDetailNotifier, checkOutNotifier);
              } catch (e) {
                stopLoading(moreDetailNotifier, checkOutNotifier);
                debugPrint("Unexpected error in doPayment: $e");
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Payment failed due to an error")),
                );
              } finally {
                _isLoading = false;
                stopLoading(moreDetailNotifier, checkOutNotifier);
              }
            }
          }
          /*     Future.delayed(Duration(seconds: 1),(){
            stopLoading(moreDetailNotifier,checkOutNotifier);
          });*/
        },
      );
    } catch (e) {
      errorMessage = e.toString();
      debugPrint("❌ Exception in confirmAndPay: $e");
      checkOutNotifier.isCheckoutLoading = false;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Payment failed: $errorMessage")),
      );
      _isLoading = false;
      notifyListeners();
    }
  }

  void stopLoading(FavoriteDoctorMoreNotifier moreDetailNotifier,
      CheckOutNotifier checkOutNotifier) {
    moreDetailNotifier.isLoading = false;
    checkOutNotifier.isCheckoutLoading = false;
    notifyListeners();
  }

  Future<void> showAppointmentSuccessDialog(BuildContext context) {
    final timeSlotNotifier = Provider.of<TimeSloatApi>(context, listen: false);
    final data = timeSlotNotifier.finalAppointmentDetails?.appointmentData;

    return showGeneralDialog(
      context: context,
      barrierDismissible: false,
      barrierLabel: "Appointment Success",
      pageBuilder: (context, animation1, animation2) {
        return Scaffold(
          backgroundColor: Colors.white, // full-screen white background
          body: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const CircleAvatar(
                        radius: 50,
                        backgroundColor: AppColors.primaryLightColor,
                        child: Icon(Icons.check, size: 60, color: Colors.white),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        "Appointment booked Successfully!",
                        textAlign: TextAlign.center,
                        style:
                            Theme.of(context).textTheme.labelMedium?.copyWith(
                                  color: AppColors.primaryLightColor,
                                  fontWeight: FontWeight.w700,
                                ),
                      ),
                      const SizedBox(height: 16),
                      RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                          style:
                              Theme.of(context).textTheme.titleSmall?.copyWith(
                                    color: AppColors.primaryTextColor,
                                    fontWeight: FontWeight.w500,
                                  ),
                          children: [
                            const TextSpan(text: "Appointment booked with "),
                            TextSpan(
                              text: data?.doctorName,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(
                                    color: AppColors.primaryTextColor,
                                    fontWeight: FontWeight.w700,
                                  ),
                            ),
                            TextSpan(
                              text: "\non ",
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(
                                    color: AppColors.primaryTextColor,
                                    fontWeight: FontWeight.w500,
                                  ),
                            ),
                            TextSpan(
                              text:
                                  "${data?.appointmentDate} ${data?.appointmentTime}",
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(
                                    color: AppColors.primaryTextColor,
                                    fontWeight: FontWeight.w700,
                                  ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 40),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryLightColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          padding: const EdgeInsets.symmetric(
                              vertical: 16, horizontal: 32),
                        ),
                        onPressed: () {
                          /*        Navigator.pop(context);*/
                          isLoading = false;
                          final appointmentNotifier =
                              context.read<AppointmentNotifier>();
                          appointmentNotifier.fetchAppointmentsForStatus(
                              "Pending"); // close dialog
                          context.router
                              .replaceAll([DashboardRoute(initialIndex: 2)]);
                        },
                        child: Text(
                          "View Appointment",
                          style:
                              Theme.of(context).textTheme.labelSmall?.copyWith(
                                    color: AppColors.white,
                                    fontWeight: FontWeight.w700,
                                  ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
      transitionBuilder: (context, animation1, animation2, child) {
        return FadeTransition(
          opacity: animation1,
          child: child,
        );
      },
      transitionDuration: const Duration(milliseconds: 300),
    );
  }
/*void resetPaymentSelection() {
    _selectedIndex = -1;
    notifyListeners();
  }*/
}
