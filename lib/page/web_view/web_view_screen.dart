import 'dart:async';
import 'dart:math';

import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:logger/logger.dart';
import 'package:makcha/resources/app_color.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:dart_jsonwebtoken/dart_jsonwebtoken.dart';

class WebViewScreen extends StatefulWidget {
  final String initialUrl;
  final String titlePage;
  final String linkHome;
  final String linkLogin;
  final bool isShowPopup;

  const WebViewScreen({super.key, required this.initialUrl, required this.titlePage, required this.linkHome, required this.linkLogin, required this.isShowPopup});

  @override
  State<WebViewScreen> createState() => _WebViewScreenState();
}

class _WebViewScreenState extends State<WebViewScreen> {
  bool _isLoading = true;
  late WebViewController controller;
  late final WebViewController webViewController;
  bool isRedirect = false;
  static const String _key = 'MyS3cur3S3cr3tKy!';
  final logger = Logger();
  final FirebaseAnalytics analytics = FirebaseAnalytics.instance;
  double _progress = 0.0;
  double positionRight = -126;

  @override
  void initState() {
    super.initState();
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (String url) async {
            setState(() {
              _isLoading = false;
            });

            // Get session from localStorage
            String? token = await controller.runJavaScriptReturningResult("localStorage.getItem('token')") as String?;
            if (token != null && token.isNotEmpty && !token.contains("null") && !isRedirect) {
              Logger().i("✅ Session Token: $token");
              saveUserData(token);
              controller.loadRequest(Uri.parse(widget.linkHome));
              isRedirect = true;
              setState(() {});
              return;
            }

            Map<String, dynamic>? userInfo = await getUserData();
            if (userInfo != null && !isRedirect) {
              controller.loadRequest(Uri.parse(widget.linkLogin));
              isRedirect = true;
              Logger().i("Login page redirect");
              setState(() {});
            }
          },
        ),
      );

    // Load the initial URL
    controller.loadRequest(Uri.parse(widget.initialUrl));
    startSessionSaver();
    _logInstallOnce();
    _logAppStart();
  }

  Future<void> _logInstallOnce() async {
    final prefs = await SharedPreferences.getInstance();
    final bool hasLoggedInstall = prefs.getBool('install_logged') ?? false;

    if (!hasLoggedInstall) {
      await analytics.logEvent(
        name: 'app_install_custom',
        parameters: {'time': DateTime.now().toIso8601String()},
      );
      await prefs.setBool('install_logged', true);
      print('Install event sent.');
    }
  }

  Future<void> _logAppStart() async {
    await analytics.setAnalyticsCollectionEnabled(true);
    await analytics.logEvent(
      name: 'app_start_custom',
      parameters: {'time': DateTime.now().toIso8601String()},
    );
    print('App start event sent.');
  }

  void startSessionSaver() {
    Timer.periodic(const Duration(seconds: 10), (timer) async {
      try {
        String? token = await controller.runJavaScriptReturningResult("localStorage.getItem('token')") as String?;

        if (token != null && token.isNotEmpty && !token.contains("null")) {
          saveUserData(token);
          logger.i("✅ Session saved: $token");
        } else {
          logger.i("⚠️ No token found in localStorage");
        }
      } catch (e) {
        logger.e("❌ Error fetching token: $e");
      }
    });
  }

  /// Mã hóa dữ liệu trước khi lưu
  static String encryptData(String plainText) {
    final key = encrypt.Key.fromUtf8(_key);
    final iv = encrypt.IV.fromLength(16);
    final encrypter = encrypt.Encrypter(encrypt.AES(key));

    final encrypted = encrypter.encrypt(plainText, iv: iv);
    return encrypted.base64;
  }

  /// Giải mã dữ liệu khi đọc
  static String decryptData(String encryptedText) {
    final key = encrypt.Key.fromUtf8(_key);
    final iv = encrypt.IV.fromLength(16);
    final encrypter = encrypt.Encrypter(encrypt.AES(key));

    final decrypted = encrypter.decrypt64(encryptedText, iv: iv);
    return decrypted;
  }

  /// Lưu thông tin user vào SharedPreferences
  Future<void> saveUserData(String jwtToken) async {
    final prefs = await SharedPreferences.getInstance();

    // Giải mã JWT để lấy thông tin user
    String cleanToken = jwtToken.replaceAll(RegExp(r'^[^a-zA-Z0-9]+|[^a-zA-Z0-9]+$'), '');
    Map<String, dynamic>? decodedToken = decodeToken(cleanToken);
    String userData = jsonEncode(decodedToken);

    // Mã hóa dữ liệu trước khi lưu
    // String encryptedData = encryptData(userData);

    await prefs.setString('user_data', userData);
    getUserData();
    Logger().i("✅ User data saved securely");
  }

  /// Lấy thông tin user từ SharedPreferences
  static Future<Map<String, dynamic>?> getUserData() async {
    final prefs = await SharedPreferences.getInstance();
    String? encryptedData = prefs.getString('user_data');

    if (encryptedData != null) {
      // String decryptedData = decryptData(encryptedData);
      Logger().i('getUserData : $encryptedData');
      return jsonDecode(encryptedData);
    }
    return null;
  }

  Map<String, dynamic>? decodeToken(String? token) {
    if ((token ?? "").isNotEmpty) {
      Logger().i(token);
      try {
        final jwt = JWT.decode(token!);
        Logger().i("🧑 jwt: ${jwt.payload}");
        return jwt.payload as Map<String, dynamic>;
      } catch (e) {
        Logger().e("❌ Token không hợp lệ: $e");
      }
      return null;
    } else {
      Logger().e("⚠️ Không tìm thấy token");
    }
    return null;
  }

  Future<void> _cleanDataLocal() async {
    final prefs = await SharedPreferences.getInstance();
    final isClear = await prefs.remove('user_data');
    if (isClear) {
      Logger().i('Clear success');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Stack(
            children: [
              WebViewWidget(controller: controller),
              AnimatedPositioned(duration: const Duration(milliseconds: 500), top: MediaQuery.of(context).size.height / 2, right: positionRight, child: navigationWidget())
            ],
          ),
        ),
        bottomNavigationBar: PreferredSize(
          preferredSize: const Size.fromHeight(3),
          child: _progress < 1.0
              ? LinearProgressIndicator(value: _progress, color: AppColor.h1890FF, borderRadius: const BorderRadius.all(Radius.circular(100)), minHeight: 2)
              : const SizedBox.shrink(),
        ),
      ),
    );
  }

  Widget navigationWidget() {
    return AnimatedOpacity(
      duration: Duration(seconds: positionRight == -126 ? 2 : 0),
      opacity: positionRight == -126 ? 0.5 : 1,
      child: AnimatedContainer(
        duration: const Duration(seconds: 1),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF6C63FF), Color(0xFF00C9FF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(100),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.2),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            InkWell(
                onTap: () {
                  setState(() {
                    positionRight = positionRight == -126 ? 0 : -126;
                  });
                },
                child: Icon(
                  positionRight == -126 ? Icons.arrow_back_ios : Icons.arrow_forward_ios,
                  color: Colors.white,
                  size: 20,
                )),
            const SizedBox(width: 10),
            InkWell(
                onTap: () {
                  controller.reload();
                },
                child: const Icon(Icons.restart_alt, color: Colors.white)),
            const SizedBox(width: 12),
            InkWell(
                onTap: () {
                  controller.loadRequest(Uri.parse(widget.initialUrl));
                },
                child: const Icon(Icons.home, color: Colors.white)),
            const SizedBox(width: 12),
            InkWell(
                onTap: () {
                  controller.goBack();
                },
                child: const Icon(Icons.arrow_back, color: Colors.white)),
          ],
        ),
      ),
    );
  }
}
