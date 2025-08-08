import 'package:flutter/material.dart';
import '../../../api/firestore_service.dart';

class AddTaskDialog extends StatefulWidget {
  final FirestoreService firestoreService;
  final String adminId;

  const AddTaskDialog({
    Key? key,
    required this.firestoreService,
    required this.adminId,
  }) : super(key: key);

  @override
  _AddTaskDialogState createState() => _AddTaskDialogState();
}

class _AddTaskDialogState extends State<AddTaskDialog> {
  final _taskController = TextEditingController();
  TimeOfDay? _selectedTime;
  String _taskType = 'routine';

  void _addTask() {
    if (_taskController.text.isEmpty || _selectedTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a task and select a time.')),
      );
      return;
    }

    widget.firestoreService.addTask(
      text: _taskController.text,
      time: '${_selectedTime!.hour.toString().padLeft(2, '0')}:${_selectedTime!.minute.toString().padLeft(2, '0')}',
      type: _taskType,
      assignedBy: widget.adminId,
    );

    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        top: 20,
        left: 20,
        right: 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Add New Task', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          TextField(
            controller: _taskController,
            decoration: const InputDecoration(
              labelText: 'Task Description (e.g., Take BP medicine)',
              border: OutlineInputBorder(),
            ),
            autofocus: true,
          ),
          const SizedBox(height: 20),
          StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) {
              return Row(
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: () async {
                        final time = await showTimePicker(
                          context: context,
                          initialTime: TimeOfDay.now(),
                        );
                        if (time != null) {
                          setState(() => _selectedTime = time);
                        }
                      },
                      child: InputDecorator(
                        decoration: const InputDecoration(
                          labelText: 'Time',
                          border: OutlineInputBorder(),
                        ),
                        child: Text(
                          _selectedTime?.format(context) ?? 'Select Time',
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  DropdownButton<String>(
                    value: _taskType,
                    onChanged: (String? newValue) {
                      setState(() {
                        _taskType = newValue!;
                      });
                    },
                    items: <String>['routine', 'medication']
                        .map<DropdownMenuItem<String>>((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value[0].toUpperCase() + value.substring(1)),
                      );
                    }).toList(),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              icon: const Icon(Icons.add_task),
              label: const Text('Add Task'),
              onPressed: _addTask,
              style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
