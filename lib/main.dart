import 'dart:io';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';
import 'package:file_picker/file_picker.dart';
import 'package:permission_handler/permission_handler.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: ToktokApp(),
  ));
}

class ToktokApp extends StatefulWidget {
  const ToktokApp({super.key});

  @override
  State<ToktokApp> createState() => _ToktokAppState();
}

class _ToktokAppState extends State<ToktokApp> {
  late final WebViewController controller;

  @override
  void initState() {
    super.initState();
    _requestPermissions();

    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0xFF0F172A))
      ..loadFlutterAsset('www/index.html');

    if (Platform.isAndroid) {
      final androidController =
          controller.platform as AndroidWebViewController;

      // تفعيل أزرار رفع الصور من المعرض
      androidController.setOnShowFileSelector((params) async {
        final result = await FilePicker.platform.pickFiles(
          type: FileType.image,
        );
        if (result != null && result.files.single.path != null) {
          return [Uri.file(result.files.single.path!).toString()];
        }
        return [];
      });

      // تفعيل زر تحديد الموقع الجغرافي (GPS)
      androidController.setGeolocationPermissionsPromptCallbacks(
        onShowPrompt: (request) async {
          return const GeolocationPermissionsResponse(
            allow: true,
            retain: true,
          );
        },
      );
    }
  }

  Future<void> _requestPermissions() async {
    await [
      Permission.location,
      Permission.photos,
      Permission.storage,
    ].request();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      body: SafeArea(
        child: WebViewWidget(controller: controller),
      ),
    );
  }
}