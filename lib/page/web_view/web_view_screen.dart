import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:makcha/resources/app_color.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:logger/logger.dart';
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
  final String urlRegister;
  final String urlProfile;
  const WebViewScreen(
      {super.key,
      required this.initialUrl,
      required this.titlePage,
      required this.linkHome,
      required this.linkLogin,
      required this.isShowPopup,
      required this.urlRegister,
      required this.urlProfile});

  @override
  State<WebViewScreen> createState() => _WebViewScreenState();
}

class _WebViewScreenState extends State<WebViewScreen> {
  late WebViewController controller;
  late final WebViewController webViewController;
  bool isRedirect = false;
  static const String _key = 'MyS3cur3S3cr3tKy!';
  final logger = Logger();
  List<String> urlRq = [];
  double _progress = 0.0;
  double positionRight = -126;
  Map _deepLinkData = {};
  Map _gcd = {};
  bool _jsInjected = false;
  // late AppsflyerSdk _appsflyerSdk;
  final FirebaseAnalytics _firebaseAnalytics = FirebaseAnalytics.instance;

  final String injectRealTimeUrlLoggerJS = '''
(function() {
  // Hook fetch
  const originalFetch = window.fetch;
  window.fetch = function() {
    const args = arguments;
    const url = args[0];

    if (window.FlutterJSChannel && url) {
      window.FlutterJSChannel.postMessage(JSON.stringify({
        type: 'fetch_url',
        url: url
      }));
    }

    return originalFetch.apply(this, arguments);
  };

  // Hook XMLHttpRequest
  const origOpen = XMLHttpRequest.prototype.open;
  XMLHttpRequest.prototype.open = function(method, url) {
    if (window.FlutterJSChannel && url) {
      window.FlutterJSChannel.postMessage(JSON.stringify({
        type: 'xhr_url',
        method: method,
        url: url
      }));
    }
    return origOpen.apply(this, arguments);
  };

  // Ping Flutter để xác nhận JS đã được inject
  if (window.FlutterJSChannel) {
    window.FlutterJSChannel.postMessage(JSON.stringify({
      type: 'ping',
      message: '✅ Real-time URL logger injected!'
    }));
  }
})();
''';
  final String injectRealTimeUrlLoggerJS1 = '''
(function() {
  // Hook fetch
  const originalFetch = window.fetch;
  window.fetch = function(input, init) {
    const url = (typeof input === 'string') ? input : input.url;
    const method = (init && init.method) || 'GET';
    const body = (init && init.body) || null;

    if (window.FlutterJSChannel && url) {
      window.FlutterJSChannel.postMessage(JSON.stringify({
        type: 'fetch_url',
        url: url,
        method: method,
        body: body
      }));
    }

    return originalFetch.apply(this, arguments);
  };

  // Hook XMLHttpRequest
  const origOpen = XMLHttpRequest.prototype.open;
  const origSend = XMLHttpRequest.prototype.send;
  XMLHttpRequest.prototype.open = function(method, url) {
    this._method = method;
    this._url = url;
    return origOpen.apply(this, arguments);
  };
  XMLHttpRequest.prototype.send = function(body) {
    if (window.FlutterJSChannel && this._url) {
      window.FlutterJSChannel.postMessage(JSON.stringify({
        type: 'xhr_url',
        method: this._method,
        url: this._url,
        body: body || null
      }));
    }
    return origSend.apply(this, arguments);
  };

  // Ping Flutter để xác nhận JS đã được inject
  if (window.FlutterJSChannel) {
    window.FlutterJSChannel.postMessage(JSON.stringify({
      type: 'ping',
      message: '✅ Real-time URL logger injected with body!'
    }));
  }
})();
''';

  @override
  void initState() {
    super.initState();
    afStart();
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (String url) async {
            Logger().i("🌐 onPageFinished: $url");
            if(!_jsInjected) {
              setState(() {
                _jsInjected = true;
              });
              await controller.runJavaScript(injectRealTimeUrlLoggerJS1);
            }
             Logger().i("✅ JavaScript injected.");
          },
          onProgress: (int progress) {
            setState(() {
              _progress = progress / 100;
            });
          },
        ),
      )
      ..addJavaScriptChannel(
        'FlutterJSChannel',
        onMessageReceived: (JavaScriptMessage message) {
          final data = jsonDecode(message.message);

          switch (data['type']) {
            case 'ping':
              Logger().i(data['message']);
              break;

            case 'fetch_url':
              checkAndHandleH5Event(data);
              break;

            case 'xhr_url':
              break;
          }
        },
      )
      ..loadRequest(Uri.parse(widget.initialUrl));
  }

  void afStart() async {
    try {
      // final AppsFlyerOptions options = AppsFlyerOptions(
      //   afDevKey: dotenv.env['AF_DEV_KEY']!,
      //   appId: dotenv.env['ID_APP']!,
      //   showDebug: true,
      //   timeToWaitForATTUserAuthorization: 15,
      //   manualStart: true,
      // );

      // _appsflyerSdk = AppsflyerSdk(options);

      // _appsflyerSdk.setCurrencyCode("USD");
      // _appsflyerSdk.enableTCFDataCollection(true);
      //
      // var forGdpr = AppsFlyerConsent.forGDPRUser(
      //   hasConsentForDataUsage: true,
      //   hasConsentForAdsPersonalization: true,
      // );
      //
      // _appsflyerSdk.setConsentData(forGdpr);
      // _appsflyerSdk.setConsentData(AppsFlyerConsent.nonGDPRUser());

      // await _appsflyerSdk.initSdk(
      //   registerConversionDataCallback: true,
      //   registerOnAppOpenAttributionCallback: true,
      //   registerOnDeepLinkingCallback: true,
      // );
      //
      // _appsflyerSdk.onInstallConversionData((res) async {
      //   print("Install Conversion Data: $res");
      //   _gcd = res;
      //
      //   if (res['is_first_launch'] == true) {
      //     await logEvent("af_first_launch", {
      //       "install_time": DateTime.now().toIso8601String(),
      //       "media_source": res['media_source'],
      //       "campaign": res['campaign'],
      //       "af_status": res['af_status'],
      //     });
      //   }
      // });
      //
      // _appsflyerSdk.onAppOpenAttribution((res) {
      //   print("App Open Attribution: $res");
      //   _deepLinkData = res;
      // });

      // _appsflyerSdk.onDeepLinking((DeepLinkResult dp) async {
      //   switch (dp.status) {
      //     case Status.FOUND:
      //       print("Deep link found: ${dp.deepLink?.toString()}");
      //       await logEvent("af_deeplink_opened", {
      //         "deep_link_value": dp.deepLink?.deepLinkValue ?? "unknown",
      //         "match_type": dp.deepLink?.matchType ?? "unknown",
      //       });
      //       break;
      //     case Status.NOT_FOUND:
      //       print("Deep link not found");
      //       break;
      //     case Status.ERROR:
      //       print("Deep link error: ${dp.error}");
      //       break;
      //     case Status.PARSE_ERROR:
      //       print("Deep link parse error");
      //       break;
      //   }
      //
      //   _deepLinkData = dp.toJson();
      // });

      // if (Platform.isAndroid) {
      //   _appsflyerSdk.performOnDeepLinking();
      // }
      //
      // _appsflyerSdk.startSDK(
      //   onSuccess: () async {
      //     await logEvent("af_open_app", {
      //       "time": DateTime.now().toIso8601String(),
      //       "platform": Platform.operatingSystem,
      //     });
      //     logger.i('On success startSDK');
      //   },
      //   onError: (int code, String message) async {
      //     logger.e('Error code: $code, mes: $message');
      //   },
      // );

      await _firebaseAnalytics.logAppOpen();
      await _firebaseAnalytics.logEvent(
        name: 'open_app',
        parameters: {
          'dateTime': DateTime.now().toIso8601String()
        },
      );
    } catch (e, stackTree) {
      logger.e('Error code: $e, mes: $stackTree');
    }

  }

  void checkAndHandleH5Event(dynamic data) {
    try {
      final url = data['url'];
      final eventValue = data['body'];

      Map<String, dynamic> result = {};

      if (eventValue != null && eventValue.toString().isNotEmpty) {
        try {
          final decoded = jsonDecode(eventValue);
          result = decoded is String ? jsonDecode(decoded) : Map<String, dynamic>.from(decoded);
        } catch (e) {}
      }

      final trackedPaths = [
        '/api/Auth/Login',
        '/api/Member/Register',
        '/api/Payment/Application',
        '/api/Member',
      ];

      final matchedPath = trackedPaths.firstWhere(
        (path) => url.contains(path),
        orElse: () => '',
      );

      if (matchedPath.isNotEmpty) {
        logger.i("📦 Xử lý H5 Event với URL: $matchedPath");
        handleEventH5Inject(matchedPath, result);
      }
    } catch (e, s) {
      logger.e('❌ Lỗi xử lý H5 event: $e\n$s');
    }
  }

  Future<void> handleEventH5Inject(String path, Map<String, dynamic> eventValue) async {
    switch (path) {
      case '/api/Auth/Login':
        urlRq.add(path);
        break;

      case '/api/Member/Register':
        urlRq.add(path);
        break;

      case '/api/Payment/Application':
        await logEvent("deposit", eventValue);
        logger.i('Deposit: ${DateTime.now().toIso8601String()} $eventValue ');
        break;

      case '/api/Member':
        if (urlRq.contains('/api/Member/Register')) {
          await logEvent("register", eventValue);
          logger.i('register: $eventValue');
          urlRq.clear();
          return;
        }

        if (urlRq.contains('/api/Auth/Login')) {
          await logEvent("login", eventValue);
          logger.i('login: $eventValue');
          urlRq.clear();
          return;
        }

        break;

      default:
        logger.w('Unknown event from path: $path');
    }
  }

  Future<bool?> logEvent(String eventName, Map<String, dynamic> eventValues) async {
    bool? logResult;

    try {
      // Gửi sự kiện lên AppsFlyer
      // logResult = await _appsflyerSdk.logEvent(eventName, sanitizeEventParams(eventValues));
      logger.i("AppsFlyer - Event logged: $eventName: $logResult");
    } catch (e) {
      logger.e("AppsFlyer - Failed to log event: $e");
    }

    try {
      await _firebaseAnalytics.logEvent(
        name: eventName,
        parameters: sanitizeEventParams(eventValues),
      );
      logger.i("Firebase - Event logged: $eventName");
    } catch (e) {
      logger.e("Firebase - Failed to log event: $e");
    }

    return logResult;
  }

  Map<String, dynamic> sanitizeEventParams(Map<String, dynamic> input) {
    return input.map((key, value) {
      if (value is bool) {
        return MapEntry(key, value ? 1 : 0);
      } else if (value is String || value is num) {
        return MapEntry(key, value);
      } else {
        return MapEntry(key, value.toString());
      }
    });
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
                  _jsInjected = false;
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
