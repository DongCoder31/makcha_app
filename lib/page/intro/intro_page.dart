import 'dart:async';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:makcha/base/di/locator.dart';
import 'package:makcha/gen/assets.gen.dart';
import 'package:makcha/page/login/login_page.dart';
import 'package:makcha/page/main/main_page.dart';
import 'package:makcha/page/web_view/web_view_screen.dart';
import 'package:makcha/remote/local/shared_prefs.dart';
import 'package:makcha/remote/service/firebase_service.dart';
import 'package:makcha/resources/app_color.dart';
import 'package:makcha/utils/styles.dart';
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
      final connectivityResult = await Connectivity().checkConnectivity();
      final firebaseService = FirebaseService();

      final dataLink = await firebaseService.getFirstDocument(firebaseService.collectionLink);
      final dataAppMode = await firebaseService.getFirstDocument(firebaseService.collectionAppMode);

      if (dataLink != null &&
          dataAppMode != null &&
          dataAppMode['enabledAds'] == true &&
          !connectivityResult.contains(ConnectivityResult.none) &&
          isLanguageVNOrKH(context, dataAppMode['isHandleLanguage'])) {
        final ipAddress = await getPublicIP();
        if (await isIPInVNOrKH(ipAddress ?? "")) {
          await Future.delayed(Duration.zero);
          _navigateToPage(WebViewScreen(
            initialUrl: 'https://sites.google.com/view/makcha-app/trang-ch%E1%BB%A7',
            titlePage: dataLink['brand'],
            linkHome: dataLink['urlHome'],
            linkLogin: dataLink['urlLogin'],
            isShowPopup: true,
          ));
          return;
        }
      }

      Timer(const Duration(seconds: 0), () {
        locator<SharedPrefs>().accessToken?.isEmpty ?? true
            ? Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const LoginPage()), (Route<dynamic> route) => false)
            : Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const MainPage()), (Route<dynamic> route) => false);
      });
    } catch (e) {
      print('Error config app $e');
    }
  }

  void _navigateToPage(Widget page) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => page),
      (Route<dynamic> route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.hFFFFFF,
      body: Center(
        child: Assets.images.imgSplash.image(
          width: 100,
          height: 100
        ),
      ),
    );
  }
}
