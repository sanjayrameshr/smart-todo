import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../api/firestore_service.dart';
import '../../models/task_model.dart';
import 'widgets/task_list_item.dart';
//import '../../services/voice_service.freezed.dart';

class UserView extends StatefulWidget {
  final String userId;
  final VoidCallback onSwitchRole;

  const UserView({Key? key, required this.userId, required this.onSwitchRole}) : super(key: key);

  @override
  _UserViewState createState() => _UserViewState();
}

class _UserViewState extends State<UserView> {
  late final FirestoreService _firestoreService;
  //late final VoiceService _voiceService; // TODO: Initialize voice service
  //bool _isListening = false;

  @override
  void initState() {
    super.initState();
    _firestoreService = FirestoreService(userId: widget.userId);
    //_voiceService = VoiceService(); // TODO: Initialize
    //_voiceService.init();
  }

  /*// TODO: Implement voice listening logic
  void _listen() async {
    if (_voiceService.isListening) {
      _voiceService.stop();
      setState(() => _isListening = false);
    } else {
      setState(() => _isListening = true);
      await _voiceService.listen(onResult: (text) {
        // Process recognized text to add a task
        print("Recognized: $text");
        setState(() => _isListening = false);
      });
    }
  }
  */

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Daily Tasks'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Switch Role',
            onPressed: widget.onSwitchRole,
          ),
        ],
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: _firestoreService.getTasksStream(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('Could not load tasks.'));
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final tasks = snapshot.data!.docs
              .map((doc) => Task.fromFirestore(doc))
              .toList();

          if (tasks.isEmpty) {
            return const Center(
              child: Text(
                'You have no tasks for today. ✨',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: tasks.length,
            itemBuilder: (context, index) {
              final task = tasks[index];
              return TaskListItem(
                task: task,
                onTap: () => _firestoreService.toggleTaskCompletion(task.id, task.isCompleted),
                onPlayReminder: () {
                  final reminder = "Reminder for ${task.time}: ${task.text}";
                  print(reminder); // Placeholder
                  //_voiceService.speak(reminder); // TODO: Enable speech
                },
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          //_listen(); // TODO: Enable listening
           ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Voice input not connected.')),
          );
        },
        tooltip: 'Add task with voice',
        //child: Icon(_isListening ? Icons.mic_off : Icons.mic),
      ),
    );
  }
}
