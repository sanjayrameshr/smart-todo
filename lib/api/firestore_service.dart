import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final String userId;
  late final CollectionReference _tasksCollection;

  FirestoreService({required this.userId}) {
    // This structure helps keep user data separate and secure
    _tasksCollection = FirebaseFirestore.instance
        .collection('tasks')
        .doc(userId)
        .collection('user_tasks');
  }

  // Get a real-time stream of tasks, ordered by time
  Stream<QuerySnapshot> getTasksStream() {
    return _tasksCollection.orderBy('time').snapshots();
  }

  // Add a new task to Firestore
  Future<void> addTask({
    required String text,
    required String time,
    required String type,
    required String assignedBy,
  }) {
    return _tasksCollection.add({
      'text': text,
      'time': time,
      'type': type,
      'isCompleted': false,
      'createdAt': FieldValue.serverTimestamp(),
      'assignedBy': assignedBy,
    });
  }

  // Update a task's completion status
  Future<void> toggleTaskCompletion(String docId, bool currentStatus) {
    return _tasksCollection.doc(docId).update({'isCompleted': !currentStatus});
  }

  // Delete a task
  Future<void> deleteTask(String docId) {
    return _tasksCollection.doc(docId).delete();
  }
}
