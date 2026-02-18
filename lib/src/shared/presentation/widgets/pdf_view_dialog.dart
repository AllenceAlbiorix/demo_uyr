import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:uyr_doctor/main.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';
import 'package:uyr_doctor/src/shared/object_box_service.dart';

class PdfViewerDialog {
  static final token = sl<ObjectBoxService>().getToken();

  /// Opens a full-screen PDF viewer with download + close icons.
  static void show(BuildContext context, String pdfUrl, String fileName) {
    if (pdfUrl.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No PDF URL found')),
      );
      return;
    }

    Navigator.of(context).push(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) {
          return Scaffold(
            appBar: AppBar(
              automaticallyImplyLeading: false,
              backgroundColor: AppColors.primaryLightColor,
              actions: [
                IconButton(
                  icon: const Icon(Icons.download, color: AppColors.white),
                  onPressed: () => downloadPDF(context, pdfUrl, fileName),
                ),
                IconButton(
                  icon: const Icon(Icons.close, color: AppColors.white),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            body: SfPdfViewer.network(
              pdfUrl,
              headers: {'Authorization': 'Bearer $token'},
            ),
          );
        },
      ),
    );
  }

  /// Handles PDF download with progress dialog
  static Future<void> downloadPDF(
      BuildContext context,
      String pdfUrl,
      String fileName,
      ) async {
    try {
      // ✅ Ask for permission only on Android
      if (Platform.isAndroid) {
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
      }

      // ✅ Create a unique timestamped filename
      final now = DateTime.now();
      final timestamp = DateFormat('yyyyMMdd_HHmmss').format(now);
      final uniqueFileName =
          '${fileName.split('.').first}_$timestamp.${fileName.split('.').last}';

      // ✅ Get platform-specific save directory
      Directory dir;
      if (Platform.isAndroid) {
        dir = Directory('/storage/emulated/0/Download');
      } else {
        dir = await getApplicationDocumentsDirectory(); // iOS safe folder
      }
      final savePath = '${dir.path}/$uniqueFileName';

      double progress = 0.0;
      CancelToken cancelToken = CancelToken();
      bool isCancelled = false;
      late void Function(void Function()) updateProgress;

      // ✅ Show progress dialog
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) {
          return StatefulBuilder(
            builder: (context, setState) {
              updateProgress = setState;
              return AlertDialog(
                title: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Downloading...'),
                    IconButton(
                      icon: const Icon(Icons.cancel, color: Colors.red),
                      onPressed: () {
                        isCancelled = true;
                        cancelToken.cancel("Download cancelled");
                        Navigator.of(context, rootNavigator: true).pop();
                      },
                    ),
                  ],
                ),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    LinearProgressIndicator(value: progress),
                    const SizedBox(height: 12),
                    Text('${(progress * 100).toStringAsFixed(0)}%'),
                  ],
                ),
              );
            },
          );
        },
      );
      await Dio().download(
        pdfUrl,
        savePath,
        cancelToken: cancelToken,
        options: Options(headers: {'Authorization': 'Bearer $token'}),
        onReceiveProgress: (received, total) {
          if (total != -1) {
            final currentProgress = received / total;
            updateProgress(() {
              progress = currentProgress;
            });
          }
        },
      );

      // ✅ On successful download
      if (!isCancelled) {
        Navigator.of(context, rootNavigator: true).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("File saved at: $savePath")),
        );

        // ✅ Open the downloaded PDF in viewer
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => Scaffold(
              appBar: AppBar(
                backgroundColor: AppColors.primaryLightColor,
                title: const Text("Downloaded PDF"),
              ),
              body: SfPdfViewer.file(File(savePath)),
            ),
          ),
        );
      }
    } catch (e) {
      Navigator.of(context, rootNavigator: true).pop();
      if (e is DioError && CancelToken.isCancel(e)) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Download cancelled")),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Download failed: $e")),
        );
      }
    }
  }
}
