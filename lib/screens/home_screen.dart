import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:college_alert_app/screens/addeventscreen.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/event_model.dart';

class HomeScreen extends StatefulWidget {
  final Event? event;
  const HomeScreen({super.key,  this.event});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(" School and College Alert")),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('events')
            .orderBy('dateTime', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text("Error loading events"));
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          final events = snapshot.data!.docs.map((doc) {
            return Event.fromMap(doc.data() as Map<String, dynamic>, doc.id);
          }).toList();
          if (events.isEmpty) {
            return const Center(child: Text("no events available"));
          }
          return ListView.builder(
            itemCount: events.length,
            itemBuilder: (context, index) {
              return EventTile(event: events[index]);
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddEventScreen()),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}

class EventTile extends StatelessWidget {
  final Event event;
  const EventTile({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        onTap: (){
       showDialogOption(context,event);
        },
        title: Text(event.title, style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(
          "${event.description}\n ${DateFormat('yyyy-MM-dd').format(event.dateTime)}",
        ),
        trailing: Text(event.category),
      ),
    );
  }
}


void showDialogOption( BuildContext context, Event event) async{

  showDialog(context: context, builder: (ctx)=>AlertDialog(
    title: Align(alignment: Alignment.center,
        child: Text("Events Options")),
    content: Text("Do you want to delete this events"),
    actions: [
      TextButton(onPressed: (){
        Navigator.pop(context);
      }, child: Text("Cancel")),
      TextButton(onPressed: (){
        try{
           FirebaseFirestore.instance.collection("events").doc(event.id).delete();
           Navigator.pop(context);
           ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Event Successfully deleted")));
        }
            catch (e){
             ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Error while deleting event $e")));
            }
      }, child: Text("Delete")),
    ],
    ),
  );
}