import 'dart:async';

import 'package:makcha/base/base_viewmodel.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../../utils/handle_message.dart';

final StreamController messageController = StreamController<String?>.broadcast();

class MainTwoVM extends BaseViewModel {
  static final flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

  @override
  void onInit() {
    initNoti();
  }

  Future<void> initNoti() async {
    await FirebaseMessaging.instance.setAutoInitEnabled(true);

    const channel = AndroidNotificationChannel(
      'High Importance Notifications', // title
      'This channel is used for important notifications.', // description
      importance: Importance.high,
    );
    await flutterLocalNotificationsPlugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()?.createNotificationChannel(channel);

    createLocalNotification();

    await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );

    FirebaseMessaging.instance.getInitialMessage().then((RemoteMessage? message) async {
      if (message != null) {
        if (kDebugMode) {
          print("FirebaseMessaging.instance $message");
        }

        var data = message.data;
        print("FirebaseMessaging.instance $data");
        //wait after loading home api
        await Future.delayed(const Duration(seconds: 5));
        if (kDebugMode) {
          print('MainHomeVM.init');
        }
      }
    });

    HandleMessage.handleMessage((RemoteMessage message) {
      print("FirebaseMessaging.onMessage.listen ${message.notification?.title ?? "No data"}");
      print("FirebaseMessaging.onMessage.listen ${message.notification?.body ?? "No data"}");
      RemoteNotification? notification = message.notification;
      if (notification?.title?.isNotEmpty ?? false) {
        showNotification(notification, notification?.title.toString() ?? "Dakcha", notification?.body.toString() ?? "Dakcha");
      }
      messageController.sink.add(null);
    });

    HandleMessage.handleMessageOpenedApp((RemoteMessage message) async {
      if (kDebugMode) {
        print('A new onMessageOpenedApp event was published!');
        print(' FirebaseMessaging.onMessageOpenedApp.listen ${message.data}');
      }
      var data = message.data;
    });
  }

  Future<void> createLocalNotification() async {
    await flutterLocalNotificationsPlugin.resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>()?.requestPermissions(
          alert: true,
          badge: true,
          sound: true,
        );

    final AndroidFlutterLocalNotificationsPlugin? androidImplementation =
        flutterLocalNotificationsPlugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
  }

  static Future<void> showNotification(RemoteNotification? notification, String title, String body) async {
    const AndroidNotificationDetails androidPlatformChannelSpecifics =
        AndroidNotificationDetails('your channel id', 'your channel name', icon: "@mipmap/logo", importance: Importance.max, priority: Priority.high, ticker: 'ticker');

    const NotificationDetails notificationDetails = NotificationDetails(android: androidPlatformChannelSpecifics);
    await flutterLocalNotificationsPlugin.show(0, title, body, notificationDetails, payload: 'item x');
  }
}
