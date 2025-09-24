import 'package:college_alert_app/services/fcm_service.dart';
import 'package:college_alert_app/services/notification_service.dart';
import 'package:flutter/material.dart';

import '../servicekey/get_serviceKey.dart';

class Notificationcheck extends StatefulWidget {
  const Notificationcheck({super.key});

  @override
  State<Notificationcheck> createState() => _NotificationcheckState();
}

class _NotificationcheckState extends State<Notificationcheck> {
  NotificationService notificationService=NotificationService();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    notificationService.requestNotificationPermission(context);
    //device token
  //
     notificationService.getDeviceToken();
    // fcm function
   // FcmService.firebaseInti();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text("notification check"),),
     body: Column(mainAxisAlignment: MainAxisAlignment.center,
       // crossAxisAlignment: CrossAxisAlignment.center,
       children: [
       Center(
         child: ElevatedButton(onPressed: () async {
           GetServiceKey getServerKey=GetServiceKey();
           String accessTokan=await getServerKey.getServiceKeyTokan();
           print(accessTokan);
         }, child: Text("get server key")),
       )

     ],),
    );
  }
}
