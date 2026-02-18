import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:uyr_doctor/main.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/route/router.gr.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';
import 'package:uyr_doctor/src/shared/object_box_service.dart';

class MainProfilePageHelper {
  final getUserDetail = sl<ObjectBoxService>().getUser();

  Widget buildHeaderContent(BuildContext context, {bool showEditIcon = true}) {
    return GestureDetector(
      onTap: () {
        if (showEditIcon) {
          context.router.push(EditProfileRoute());
        }
      },
      child: Container(
        margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.primaryLightColor,
          borderRadius: BorderRadius.circular(20),
        ),
        child: StreamBuilder(
          stream: sl<ObjectBoxService>().watchPhoneNumber(),
          builder: (context, snapshot) {
            // ✅ Handle loading and null data properly
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(color: AppColors.white),
              );
            }

            if (!snapshot.hasData || snapshot.data == null) {
              // no data yet
              return Row(
                children: [
                  const CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.white24,
                    child: Icon(Icons.person, size: 40, color: Colors.white),
                  ),
                  12.toHSB,
                  Expanded(
                    child: Text(
                      "Loading profile...",
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: AppColors.white,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ),
                ],
              );
            }

            final data = snapshot.data;

            return Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.grey.shade200,
                  child: ClipOval(
                    child: (data?.profilePhotoUrl != null &&
                            (data?.profilePhotoUrl ?? "").isNotEmpty)
                        ? CachedNetworkImage(
                            imageUrl: data?.profilePhotoUrl ?? "",
                            width: 60,
                            height: 60,
                            fit: BoxFit.cover,
                            placeholder: (context, url) => Center(
                              child: Text(
                                _getInitials(
                                  data?.firstName,
                                  data?.lastName,
                                ),
                                style: const TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primaryLightColor,
                                ),
                              ),
                            ),
                            errorWidget: (context, url, error) => Center(
                              child: Text(
                                _getInitials(
                                  data?.firstName,
                                  data?.lastName,
                                ),
                                style: const TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primaryLightColor,
                                ),
                              ),
                            ),
                          )
                        : Center(
                            child: Text(
                              _getInitials(
                                data?.firstName,
                                data?.lastName,
                              ),
                              style: const TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primaryLightColor,
                              ),
                            ),
                          ),
                  ),
                ),
                12.toHSB,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "${data?.firstName ?? ""} ${data?.lastName ?? ""}",
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: AppColors.white,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      4.toVSB,
                      Text(
                        "${data?.phoneNumber ?? ""}",
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.white,
                            ),
                      ),
                    ],
                  ),
                ),
                if (showEditIcon)
                  CircleAvatar(
                    backgroundColor: Colors.white,
                    child: IconButton(
                      icon: const Icon(
                        Icons.mode_edit_outline_sharp,
                        color: AppColors.primaryLightColor,
                      ),
                      onPressed: () {
                        context.router.push(EditProfileRoute());
                      },
                    ),
                  )
              ],
            );
          },
        ),
      ),
    );
  }

  Widget buildSettingsTile(
      IconData icon, String title, VoidCallback onTap, BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: AppColors.iconColour,
        child: Icon(icon, color: AppColors.primaryLightColor),
      ),
      title: Text(
        title,
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: AppColors.primaryTextColour,
              fontWeight: FontWeight.bold,
            ),
      ),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }

  /// Helper to get initials safely
  String _getInitials(String? firstName, String? lastName) {
    String firstInitial = (firstName != null && firstName.isNotEmpty)
        ? firstName[0].toUpperCase()
        : "";
    String lastInitial = (lastName != null && lastName.isNotEmpty)
        ? lastName[0].toUpperCase()
        : "";
    return "$firstInitial$lastInitial";
  }
}
