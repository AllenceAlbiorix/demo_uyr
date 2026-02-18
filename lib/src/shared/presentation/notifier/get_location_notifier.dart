
import 'package:flutter/cupertino.dart';
import 'package:geocoding/geocoding.dart';

class GetLocationNotifier extends ChangeNotifier {
  Future<String> getAddressFromLatLng(double latitude, double longitude) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(latitude, longitude);

      if (placemarks.isNotEmpty) {
        final Placemark place = placemarks.first;

        // Combine all relevant fields into a full address
        String address = '';

        if (place.name != null && place.name!.isNotEmpty) {
          address += '${place.name}, ';
        }
        if (place.subThoroughfare != null && place.subThoroughfare!.isNotEmpty) {
          address += '${place.subThoroughfare}, ';
        }
        if (place.thoroughfare != null && place.thoroughfare!.isNotEmpty) {
          address += '${place.thoroughfare}, ';
        }
        if (place.subLocality != null && place.subLocality!.isNotEmpty) {
          address += '${place.subLocality}, ';
        }
        if (place.locality != null && place.locality!.isNotEmpty) {
          address += '${place.locality}, ';
        }
        if (place.administrativeArea != null && place.administrativeArea!.isNotEmpty) {
          address += '${place.administrativeArea}, ';
        }
        if (place.postalCode != null && place.postalCode!.isNotEmpty) {
          address += '${place.postalCode}, ';
        }
        if (place.country != null && place.country!.isNotEmpty) {
          address += '${place.country}';
        }

        // Remove trailing comma if any
        return address.trim().replaceAll(RegExp(r', $'), '');
      } else {
        return "No address available";
      }
    } catch (e) {
      return "Error: $e";
    }
  }

}
