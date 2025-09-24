import 'package:cloud_firestore/cloud_firestore.dart';

class Event {
  final String id;
  final String title;
  final String description;
  final String category;
  final DateTime dateTime;

  Event({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.dateTime,
  });

  /// Firestore --> Event
  factory Event.fromMap(Map<String, dynamic> map, String id) {
    return Event(
      id: id,
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      category: map['category'] ?? '',
      dateTime: (map['dateTime'] as Timestamp).toDate(), // ✅ consistent key
    );
  }

  /// Event --> Firestore
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'category': category,
      'dateTime': Timestamp.fromDate(dateTime), // ✅ consistent key
    };
  }
}
