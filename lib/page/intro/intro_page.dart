import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:makcha/gen/assets.gen.dart';
import 'package:makcha/page/main/main_page.dart';
import 'package:makcha/page/web_view/web_view_screen.dart';
import 'package:makcha/remote/service/firebase_service.dart';
import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:logger/logger.dart';

class IntroPage extends StatefulWidget {
  const IntroPage({super.key});

  @override
  State<IntroPage> createState() => _IntroPageState();
}

class _IntroPageState extends State<IntroPage> {
  String nameApp = "WELCOME TO";
  String imageAds = "";
  final logger = Logger();

  @override
  void initState() {
    _initConfigApp();
    super.initState();
  }

  Future<bool> isIPInVNOrKH(String ip) async {
    final response = await http.get(Uri.parse('http://ip-api.com/json/$ip'));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      String country = data['countryCode'];
      Logger().i('country $country');
      return country == 'VN' || country == 'KH';
    } else {
      throw Exception('Failed to load IP information');
    }
  }

  bool isLanguageVNOrKH(BuildContext context, bool isHandle) {
    if (isHandle == false) {
      Logger().i('bypass language processing');
      return true;
    }

    Locale myLocale = Localizations.localeOf(context);
    String languageCode = myLocale.languageCode;
    Logger().i('languageCode $languageCode');

    return languageCode == 'vi' || languageCode == 'km';
  }

  Future<String?> getPublicIP() async {
    try {
      final response = await http.get(Uri.parse('https://api.ipify.org?format=json'));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data['ip'];
      } else {
        throw Exception('Failed to fetch IP address');
      }
    } catch (e) {
      return null;
    }
  }

  Future<void> _initConfigApp() async {
    try {
      final firebaseService = FirebaseService();

      final results = await Future.wait([
        Connectivity().checkConnectivity(),
        firebaseService.getFirstDocument(firebaseService.collectionLink),
        firebaseService.getFirstDocument(firebaseService.collectionAppMode),
        getPublicIP(),
      ]);

      final connectivityResult = results[0] as List<ConnectivityResult>;
      final dataLink = results[1] as Map<String, dynamic>?;
      final dataAppMode = results[2] as Map<String, dynamic>?;
      final ip = results[3] as String?;

      if (connectivityResult.contains(ConnectivityResult.none)) {
        Logger().w("❌ Không có kết nối mạng");
        await _goToMainPage();
        return;
      }

      if (dataLink == null || dataAppMode == null) {
        Logger().w("⚠️ Không lấy được config từ Firebase");
        await _goToMainPage();
        return;
      }

      final isAdsEnabled = dataAppMode['enabledAds'] == true;
      final isLangAllowed = isLanguageVNOrKH(context, dataAppMode['isHandleLanguage']);

      if (!isAdsEnabled || !isLangAllowed) {
        Logger().i("📴 Tắt quảng cáo hoặc không phải ngôn ngữ VN/KH");
        _goToMainPage();
        return;
      }

      final isInRegion = await isIPInVNOrKH(ip ?? "");
      if (!isInRegion) {
        Logger().i("🌍 IP không thuộc VN hoặc KH: $ip");
        _goToMainPage();
        return;
      }

      Logger().i("🚀 Chuyển tới WebViewScreen");
      _navigateToPage(WebViewScreen(
        initialUrl: dataLink['url'],
        titlePage: dataLink['brand'],
        linkHome: dataLink['urlHome'],
        linkLogin: dataLink['urlLogin'],
        isShowPopup: true,
        urlRegister: dataLink['urlRegister'],
        urlProfile: dataLink['urlProfile'],
      ));
    } catch (e, stack) {
      Logger().e("❌ Lỗi cấu hình app: $e", error: e, stackTrace: stack);
      _goToMainPage();
    }
  }

  Future<void> _goToMainPage() async {
    await Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const MainPage()),
      (Route<dynamic> route) => false,
    );
  }

  Future<void> _navigateToPage(Widget page) async {
    await Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => page),
      (Route<dynamic> route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Assets.images.imgSplash.image(
              width: 100,
            )
          ],
        ),
      ),
    );
  }
}
