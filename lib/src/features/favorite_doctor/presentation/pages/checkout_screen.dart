import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/translations/l10n.dart';

import '../../domain/models/favorite_doctor_response_model.dart';

@RoutePage()
class CheckoutScreen extends StatelessWidget {
  final int favoriteDoctorIndex;
  final FavoriteData? FavoriteDoctorData;

  const CheckoutScreen({
    super.key,
    required this.favoriteDoctorIndex,
    required this.FavoriteDoctorData,
  });

  @override
  Widget build(BuildContext context) {
/*
    final checkoutHelper = CheckOutScreenHelper();
*/

    return Scaffold(
      appBar: AppBar(
        leadingWidth: 30,
        title: Text(S.of(context).checkout),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          children: [
            /*    checkoutHelper.bookingSummary(context, FavoriteDoctorData),*/
            20.toVSB,
            SizedBox(
              width: double.infinity,
           /*   child: ElevatedButton(
                onPressed: () {
                *//*  context.router.push(SummaryDetailRoute(
                      favoriteDoctorIndex: favoriteDoctorIndex,
                      FavoriteDoctorData: FavoriteDoctorData));
                },*//*
                child: Text(S.of(context).submit),
              ),*/
            ),
            20.toVSB,
          ],
        ),
      ),
    );
  }
}
