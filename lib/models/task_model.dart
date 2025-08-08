import 'package:cloud_firestore/cloud_firestore.dart';

class Task {
  final String id;
  final String text;
  final String time;
  final String type;
  final bool isCompleted;
  final Timestamp? createdAt;

  Task({
    required this.id,
    required this.text,
    required this.time,
    required this.type,
    required this.isCompleted,
    this.createdAt,
  });

  // Factory constructor to create a Task from a Firestore document
  factory Task.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return Task(
      id: doc.id,
      text: data['text'] ?? '',
      time: data['time'] ?? '00:00',
      type: data['type'] ?? 'routine',
      isCompleted: data['isCompleted'] ?? false,
      createdAt: data['createdAt'] as Timestamp?,
    );
  }
}
