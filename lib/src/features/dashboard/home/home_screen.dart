import 'package:auto_route/auto_route.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:uyr_doctor/main.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/helper/helper.dart';
import 'package:uyr_doctor/src/core/route/router.gr.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';
import 'package:uyr_doctor/src/core/translations/l10n.dart';
import 'package:uyr_doctor/src/features/dashboard/appointment_list/presentation/notifier/appointment_notifier.dart';
import 'package:uyr_doctor/src/features/dashboard/home/home_helper.dart';
import 'package:uyr_doctor/src/features/dashboard/home/notifier/bottom_navigation_notifier.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/presentation/notifier/favorite_doctor_notifier.dart';
import 'package:uyr_doctor/src/shared/object_box_service.dart';
import 'package:uyr_doctor/src/shared/presentation/notifier/get_user_detail_notifier.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/cached_image_widget.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/choose_dialog_role.dart';

import '../../../core/utils/constant/app_constants.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final HomeScreenHelper homeScreenHelper = HomeScreenHelper();

  final getUserDetail = sl<ObjectBoxService>().getUser();
  static String?
      _cachedLocation; // Static variable to store the fetched location
  String _currentLocationDisplay = "Fetching location..."; // Display state

  @override
  void initState() {
    super.initState();
    // Schedule location fetching and API call after the first frame
    // Fetch location only if not cached
    if (_cachedLocation == null) {
      _fetchCountryFromLocation();
    } else {
        setState(() {
          _currentLocationDisplay = _cachedLocation!;
        });
      }
    // Call API to get latest appointments
    final notifier = context.read<AppointmentNotifier>();
    notifier.getLatestAppointments();
  }

  String pickBestLocation(List<Placemark> placemarks) {
    if (placemarks.isEmpty) return "Location not found";

    // Try locality (city)
    final withLocality = placemarks.firstWhere(
      (p) =>
          (p.locality?.isNotEmpty ?? false) && (p.country?.isNotEmpty ?? false),
      orElse: () => Placemark(),
    );
    if (withLocality.locality?.isNotEmpty ?? false) {
      return "${withLocality.locality}, ${withLocality.country}";
    }

    // Try district/subAdministrativeArea
    final withDistrict = placemarks.firstWhere(
      (p) =>
          (p.subAdministrativeArea?.isNotEmpty ?? false) &&
          (p.country?.isNotEmpty ?? false),
      orElse: () => Placemark(),
    );
    if (withDistrict.subAdministrativeArea?.isNotEmpty ?? false) {
      return "${withDistrict.subAdministrativeArea}, ${withDistrict.country}";
    }

    // Try administrativeArea (state/province)
    final withAdmin = placemarks.firstWhere(
      (p) =>
          (p.administrativeArea?.isNotEmpty ?? false) &&
          (p.country?.isNotEmpty ?? false),
      orElse: () => Placemark(),
    );
    if (withAdmin.administrativeArea?.isNotEmpty ?? false) {
      return "${withAdmin.administrativeArea}, ${withAdmin.country}";
    }

    // Fallback: just country
    final countryOnly = placemarks.firstWhere(
      (p) => p.country?.isNotEmpty ?? false,
      orElse: () => Placemark(),
    );
    if (countryOnly.country?.isNotEmpty ?? false) {
      return countryOnly.country!;
    }

    return "Location not found";
  }

  Future<void> _fetchCountryFromLocation() async {
    try {
      LocationPermission permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        // Request permission
        permission = await Geolocator.requestPermission();

        if (permission == LocationPermission.denied) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content:
                    Text("Location permission denied. Cannot fetch location."),
                backgroundColor: Colors.red,
              ),
            );
          }
          setState(() {
            _currentLocationDisplay = "Unknown";
            _cachedLocation = "Unknown"; // Cache the "Unknown" state
          });
          return;
        }
      }

      // Check if location services are enabled
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                  "Location services are disabled. Please enable them to fetch your location."),
              backgroundColor: Colors.orange,
            ),
          );
        }
        setState(() {
          _currentLocationDisplay = "Location services disabled";
          _cachedLocation = "Location services disabled";
        });
        return;
      }

      final pos = await Geolocator.getCurrentPosition(
        locationSettings: LocationSettings(accuracy: LocationAccuracy.high),
      );

      final placemarks = await placemarkFromCoordinates(
        pos.latitude,
        pos.longitude,
      );

      if (placemarks.isNotEmpty) {
        final fetchedLocation = pickBestLocation(placemarks);
        setState(() {
          _currentLocationDisplay = fetchedLocation;
          _cachedLocation = fetchedLocation; // Cache the fetched location
        });
      } else {
        setState(() {
          _currentLocationDisplay = "Location not found";
          _cachedLocation = "Location not found"; // Cache the "not found" state
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Error fetching location: $e"),
            backgroundColor: Colors.red,
          ),
        );
      }
      setState(() {
        _currentLocationDisplay = "Unknown";
        _cachedLocation = "Unknown"; // Cache the "Unknown" state due to error
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final getUserDetailNotifier = context.watch<GetUserDetailNotifier>();
    return AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle(
          statusBarColor: AppColors.primaryLightColor,
          statusBarBrightness: Brightness.dark,
        ),
        child: Scaffold(
          appBar: AppBar(
            toolbarHeight: 0,
            backgroundColor: AppColors.primaryLightColor,
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 0),
            child: SafeArea(
              child: SingleChildScrollView(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.primaryLightColor,
                          borderRadius: BorderRadius.only(
                              bottomRight: Radius.circular(24),
                              bottomLeft: Radius.circular(24)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            10.toVSB,
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 16),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  SizedBox(
                                      height: 35,
                                      width: 35,
                                      child: ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(20),
                                          child: Image.asset(
                                              Helper.getImagePath(logo)))),
                                  10.toHSB,
                                  Text(
                                    'UYR DOCTORS',
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium!
                                        .copyWith(
                                          fontSize: 24,
                                          color: Colors.white,
                                        ),
                                  ),
                                  Spacer(),
                                  Row(
                                    children: [
                                      /*         customActionButton(
                                  isDotVisible: true,
                                  icon: Icons.notifications_none_rounded,
                                  onPressed: () {},
                                ),*/
                                      10.toHSB,
                                      customActionButton(
                                        isDotVisible: false,
                                        icon: Icons.favorite,
                                        onPressed: () async {
                                          final notifier = context
                                              .read<FavoriteDoctorNotifier>();
                                          notifier.searchController.clear();
                                          showDialog(
                                            context: context,
                                            barrierDismissible: false,
                                            builder: (_) => const Center(
                                              child:
                                                  CircularProgressIndicator(),
                                            ),
                                          );

                                          try {
                                            await notifier
                                                .fetchFavoriteDoctorList(
                                                    isInitial: true);

                                            if (context.mounted) {
                                              Navigator.pop(context);
                                            }
                                            if (context.mounted) {
                                              context.router
                                                  .push(FavoriteDoctorRoute());
                                            }
                                          } catch (e) {
                                            if (context.mounted) {
                                              Navigator.pop(context);
                                            }
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(
                                              SnackBar(
                                                  content: Text(
                                                      "Failed to fetch favorites: $e")),
                                            );
                                          }
                                        },
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            10.toVSB,
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'Hi, ${getUserDetailNotifier.userDetail?.firstName != null && getUserDetailNotifier.userDetail!.firstName!.isNotEmpty ? "${getUserDetailNotifier.userDetail!.firstName![0].toUpperCase()}${getUserDetailNotifier.userDetail!.firstName!.substring(1)}" : ""}',
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium!
                                            .copyWith(
                                              color: Colors.white,
                                            ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 0),
                                        child: Text(
                                          DateFormat('E, MMM d')
                                              .format(DateTime.now()),
                                          style: Theme.of(context)
                                              .textTheme
                                              .labelMedium
                                              ?.copyWith(
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.w600),
                                        ),
                                      ),
                                    ],
                                  ),
                                  10.toVSB,
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 4),
                                    margin: EdgeInsets.symmetric(vertical: 4),
                                    decoration: BoxDecoration(
                                      color: AppColors.secondaryLightColor,
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        const Icon(
                                          Icons.location_on,
                                          size: 16,
                                          color: AppColors.primaryLightColor,
                                        ),
                                        const SizedBox(width: 5),
                                        Flexible(
                                          child: Text(_currentLocationDisplay,
                                              // Display location state
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .labelSmall,
                                              maxLines: 2, // Limit to 2 lines
                                              overflow: TextOverflow.ellipsis),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            20.toVSB,
                          ],
                        ),
                      ),
                      20.toVSB,
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Column(
                          children: [
                            Container(
                              width: context.mSize.width,
                              child: ElevatedButton(
                                onPressed: () {
                                  showDialog(
                                    context: context,
                                    builder: (context) =>
                                        const ChooseRoleDialog(),
                                  );
                                },
                                child: Text(S.of(context).book_an_appointment),
                              ),
                            ),
                            30.toVSB,
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  S.of(context).recent_activities,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(fontWeight: FontWeight.w600),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    context
                                        .read<BottomNavProvider>()
                                        .updateIndex(2); // 👈 Go to index 3
                                  },
                                  child: Text(
                                    'View All',
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelMedium
                                        ?.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: AppColors.primaryLightColor,
                                          fontSize: 16,
                                        ),
                                  ),
                                ),
                              ],
                            ),
                            // Consumer for AppointmentNotifier
                            Consumer<AppointmentNotifier>(
                              builder: (context, notifier, child) {
                                final carouselItems =
                                    notifier.latestFiveAppointments;

                                // Show loader if still loading appointments
                                if (notifier.isLoading &&
                                    carouselItems.isEmpty) {
                                  return _buildCarouselItem(context,
                                      isLoading: true, itemData: null);
                                }
                                // Show "No activities found" if not loading and list is empty
                                else if (!notifier.isLoading &&
                                    carouselItems.isEmpty) {
                                  return _buildCarouselItem(context,
                                      isLoading: false, itemData: null);
                                }
                                // Show carousel with data
                                else {
                                  bool shouldAutoPlay =
                                      carouselItems.length > 1;
                                  return CarouselSlider(
                                    options: CarouselOptions(
                                      autoPlay: shouldAutoPlay,
                                      enlargeCenterPage: true,
                                      viewportFraction: 1.0,
                                    ),
                                    items: carouselItems
                                        .map((itemData) => _buildCarouselItem(
                                            context,
                                            isLoading: false,
                                            itemData: itemData))
                                        .toList(),
                                  );
                                }
                              },
                            ),
                            20.toVSB,
                          ],
                        ),
                      ),
                    ]),
              ),
            ),
          ),
        ));
  }

  Widget _buildCarouselItem(BuildContext context, {
    required bool isLoading,
    required dynamic itemData,
  }) {
    final bool hasActivity = itemData != null;
    return Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: EdgeInsets.only(top: hasActivity ? 0 : 20),
        child: Container(
          height: 160,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: AppColors.secondaryLightColor,
          ),
          child: Row(
            children: [
              // Left side: doctor info
              Expanded(
                flex: 2,
                child: Padding(
                  padding: const EdgeInsets.only(left: 16),
                  child: isLoading
                      ? const Center(
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: AppColors.primaryLightColor,
                          ),
                        )
                      : hasActivity
                          ? Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "${itemData.drFname ?? ""} ${itemData.drLname ?? ""}",
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelMedium
                                      ?.copyWith(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14,
                                      ),
                                ),
                                Row(
                                  children: [
                                    Flexible(
                                      child: Text(
                                        itemData.appointmentDate ?? "",
                                        style: Theme.of(context)
                                            .textTheme
                                            .labelMedium
                                            ?.copyWith(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 10,
                                            ),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Text(
                                      itemData.appointmentTime ?? "",
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelMedium
                                          ?.copyWith(
                                            fontWeight: FontWeight
                                                .w600, // Adjusted weight
                                            fontSize: 10,
                                          ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  "Patient Name: ${itemData.pFname ?? ""}${itemData.pLname}",
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelMedium
                                      ?.copyWith(
                                        fontWeight: FontWeight.w400,
                                        fontSize: 10,
                                      ),
                                  maxLines: 3,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Text(
                                  "Charges: ${itemData.amount ?? "Fee"}",
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelMedium
                                      ?.copyWith(
                                        fontWeight: FontWeight.w400,
                                        fontSize: 10,
                                      ),
                                ),
                                Text(
                                  "Booking Type: ${itemData.bookingType ?? ""}",
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelMedium
                                      ?.copyWith(
                                        fontWeight: FontWeight.w400,
                                        fontSize: 10,
                                      ),
                                ),
                              ],
                            )
                          : Center(
                              child: Text(
                                S.of(context).no_activities,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      color: Colors.red,
                                      fontSize: 16,
                                    ),
                              ),
                            ),
                ),
              ),
              10.toHSB,

              // Right side: background + doctor image
              Expanded(
                flex: 2,
                child: Stack(
                  children: [
                    // Background image (will not cut now)
                    ClipRRect(
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(16),
                        bottomRight: Radius.circular(16),
                      ),
                      child: Image.asset(
                        Helper.getImagePath('3.png'),
                        fit: BoxFit.fill,
                      ),
                    ),

                    // Doctor profile image (if needed, uncomment and adapt)
                    if (hasActivity &&
                        itemData.profile_photo_url != null &&
                        itemData.profile_photo_url.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(left: 0),
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: ClipRRect(
                            borderRadius: const BorderRadius.only(
                              topRight: Radius.circular(16),
                              bottomRight: Radius.circular(16),
                              topLeft: Radius.circular(75),
                              bottomLeft: Radius.circular(70),
                            ),
                            child: CachedImageWidget(
                              imageUrl: itemData.profile_photo_url ?? "",
                              width: context.mSize.width * 0.34,
                              height: context.mSize.width * 0.5,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildSpecialistCard({
    required BuildContext context,
    required IconData icon,
    required String specialistName,
    required String doctorCount,
  }) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 8),
      height: 70,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.inputBorderColor),
      ),
      padding: const EdgeInsets.only(left: 10, top: 8, bottom: 8),
      child: Row(
        children: [
          Container(
            height: 50,
            width: 50,
            decoration: BoxDecoration(
              color: AppColors.primaryLightColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppColors.white),
          ),
          10.toHSB,
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                specialistName,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
              ),
              4.toVSB,
              Row(
                children: [
                  Text(
                    '$doctorCount doctors',
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                        ),
                  ),
                  8.toHSB,
                  const Icon(Icons.arrow_forward_outlined),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget customActionButton({
    required bool isDotVisible,
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return Stack(
      alignment: Alignment.center,
      children: [
        IconButton(
          icon: Icon(icon),
          iconSize: 22,
          color: Colors.red,
          onPressed: onPressed,
          visualDensity: VisualDensity(horizontal: -4, vertical: -4),
        ),
        if (isDotVisible)
          Positioned(
            right: 12,
            top: 10,
            child: Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
              ),
            ),
          ),
      ],
    );
  }
}