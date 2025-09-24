import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:college_alert_app/models/event_model.dart';
import 'package:college_alert_app/servicekey/get_serviceKey.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter/material.dart';

import '../main.dart';

class AddEventScreen extends StatefulWidget {
  const AddEventScreen({super.key});

  @override
  State<AddEventScreen> createState() => _AddEventScreenState();
}

class _AddEventScreenState extends State<AddEventScreen> {
  final titleCont = TextEditingController();
  final descriptionCont = TextEditingController();
  final categoryCont = TextEditingController();
  DateTime? selectedDate;

  final _formKey = GlobalKey<FormState>();
  // function for form
  Future<void> _savedEvent() async {
    try {
      if (_formKey.currentState!.validate() && selectedDate != null) {
        final firestore = FirebaseFirestore.instance;

        // Check for duplicate
        final query = await firestore
            .collection('events')
            .where('title', isEqualTo: titleCont.text.trim())
            .where('dateTime', isEqualTo: Timestamp.fromDate(selectedDate!))
            .where('category', isEqualTo: categoryCont.text.trim())
            .get();

        if (query.docs.isNotEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Event already exists")),
          );
          return;
        }

        // Add new event
        await firestore.collection('events').add({
          "title": titleCont.text.trim(),
          "description": descriptionCont.text.trim(),
          "category": categoryCont.text.trim(),
          "dateTime": Timestamp.fromDate(selectedDate!),
        });

        // Show notification instantly
        await notificationsPlugin.show(
          0,
          titleCont.text.trim(),
          "${descriptionCont.text.trim()}\n${categoryCont.text.trim()}\n${selectedDate!}",
          NotificationDetails(
            android: AndroidNotificationDetails(
              "notification-youtube",
              "YouTube Notifications",
              importance: Importance.max,
              priority: Priority.max,
            ),
            iOS: DarwinNotificationDetails(),
          ),
          payload: "event_saved",
        );

        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Event successfully added")),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Please fill all fields")),
        );
      }
    } catch (e) {
      print("Firestore Error: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Events")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: titleCont,
                decoration: const InputDecoration(labelText: "Event Title"),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter title";
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: descriptionCont,
                decoration: const InputDecoration(labelText: "Description"),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter description";
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: categoryCont,
                decoration: const InputDecoration(labelText: "Category"),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter category";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  final pickDate = await showDatePicker(
                    context: context,
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2040),
                    initialDate: DateTime.now(),
                  );
                  if (pickDate != null) {
                    setState(() {
                      selectedDate = pickDate;
                    });
                  }
                },
                child: Text(
                  selectedDate == null
                      ? "Pick Event Date"
                      : "Date: ${selectedDate!.toLocal().toString().split(' ')[0]}",
                ),
              ),
              SizedBox(height: 20),
              ElevatedButton(onPressed: _savedEvent, child: Text("save Event")),
            ],
          ),
        ),
      ),
    );
  }
}
