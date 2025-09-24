

import 'package:college_alert_app/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

import '../models/event_model.dart';

class LocalFlutterNotification extends StatefulWidget {
  final Event? event;
  const LocalFlutterNotification({super.key, this.event});

  @override
  State<LocalFlutterNotification> createState() =>
      _LocalFlutterNotificationState();
}

class _LocalFlutterNotificationState extends State<LocalFlutterNotification> {
  void showNotification(Event event) async {
    AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
      "notification-youtube",
      "YouTube Notifications",
      importance: Importance.max,
      priority: Priority.max,
    );
    DarwinNotificationDetails iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );
    NotificationDetails notificationDetails = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );
    DateTime scheduleDate = DateTime.now().add(Duration(seconds: 5));
    await notificationsPlugin.zonedSchedule(
      0,
      event.title,
      "${event.description}\n${event.category}\n${event.dateTime}",
      tz.TZDateTime.from(scheduleDate, tz.local),
      notificationDetails,
      androidScheduleMode: AndroidScheduleMode.exact,
      payload: "notification received",
    );
  }
  /// are app launch from  notification
  void checkForNotification() async {
    NotificationAppLaunchDetails? details = await notificationsPlugin
        .getNotificationAppLaunchDetails();
    if(details!= null){
      if(details.didNotificationLaunchApp){
        NotificationResponse? response=details.notificationResponse;
        if(response != null){
          String? payload=response.payload;
          print("Notification payload: $payload");
        }
      }
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          if (widget.event != null) {
            showNotification(widget.event!);
          } else {
            notificationsPlugin.show(
              0,
              "No Event",
              "Currently no event data available",
              NotificationDetails(
                android: AndroidNotificationDetails(
                  "notification-youtube",
                  "YouTube Notifications",
                  importance: Importance.max,
                  priority: Priority.max,
                ),
                iOS: DarwinNotificationDetails(),
              ),
            );
            debugPrint("Event is null, cannot show notification");
          }
        },
        child: Icon(Icons.ads_click),
      ),
    );
  }
}
