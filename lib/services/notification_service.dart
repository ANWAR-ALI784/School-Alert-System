

import 'package:app_settings/app_settings.dart';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
  ///its use with signup and login
class NotificationService {
  FirebaseMessaging messaging = FirebaseMessaging.instance;
 /// for requesting notification
  Future<void> requestNotificationPermission(BuildContext context) async {
    NotificationSettings settings = await messaging.requestPermission(
      alert: true,
      announcement: true,
      badge: true,
      carPlay: true,
      criticalAlert: true,
      provisional: true,
      sound: true,
    );
    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      print("user granted permission ");
    }
    else if (settings.authorizationStatus == AuthorizationStatus.provisional){
      print("user provisional granted permission");
    }
    else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Notification permission denied,Please allow notification to receive update",),),);
      Future.delayed(Duration(seconds: 2),(){
        AppSettings.openAppSettings(
          type: AppSettingsType.notification
        );

      });

    }
  }
  ///get  device token bcs different mobile have diff notification send
Future<String>getDeviceToken()async{
    NotificationSettings settings=await messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
    String? token =await messaging.getToken();
    print("token => $token");
    return token!;

}
}
