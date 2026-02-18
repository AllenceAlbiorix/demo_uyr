import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:path_provider/path_provider.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';
import 'package:uyr_doctor/src/shared/object_box_service.dart';
import 'package:uyr_doctor/main.dart';

class ImageViewerDialog {
  static final token = sl<ObjectBoxService>().getToken();

  static void show(BuildContext context, String imageUrl, String fileName) {
    Navigator.of(context).push(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) {
          return Scaffold(
            appBar: AppBar(
              backgroundColor: AppColors.primaryLightColor,
              automaticallyImplyLeading: false,
              actions: [
                IconButton(
                  icon: const Icon(Icons.download, color: Colors.white),
                  onPressed: () => _downloadImage(context, imageUrl, fileName),
                ),
                IconButton(
                  icon: const Icon(Icons.close, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            body: Center(
              child: InteractiveViewer(
                child: Image.network(
                  imageUrl,
                  headers: {'Authorization': 'Bearer $token'},
                  fit: BoxFit.contain,
                  errorBuilder: (_, __, ___) =>
                  const Text('Failed to load image'),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  static Future<void> _downloadImage(
      BuildContext context, String imageUrl, String fileName) async {
    try {
      Directory? dir;

      if (Platform.isAndroid) {
        // ✅ Android permissions
        final androidInfo = await DeviceInfoPlugin().androidInfo;
        final sdkInt = androidInfo.version.sdkInt;

        final status = sdkInt >= 33
            ? await Permission.mediaLibrary.request()
            : await Permission.storage.request();

        if (!status.isGranted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Permission denied")),
          );
          return;
        }

        dir = Directory('/storage/emulated/0/Download');
      } else if (Platform.isIOS) {
        // ✅ iOS: Save inside app documents directory
        dir = await getApplicationDocumentsDirectory();
      }

      if (dir == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Failed to access save directory")),
        );
        return;
      }

      // Timestamped file name
      final now = DateTime.now();
      final timestamp = DateFormat('yyyyMMdd_HHmmss').format(now);
      final uniqueFileName =
          '${fileName.split('.').first}_$timestamp.${fileName.split('.').last}';

      final savePath = '${dir.path}/$uniqueFileName';

      await Dio().download(
        imageUrl,
        savePath,
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            Platform.isIOS
                ? "Image saved inside app folder:\n$savePath"
                : "Image saved to Downloads:\n$savePath",
          ),
          duration: const Duration(seconds: 4),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Download failed: $e")),
      );
    }
  }
}
