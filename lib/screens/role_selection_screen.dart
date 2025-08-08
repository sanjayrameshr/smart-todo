import 'package:flutter/material.dart';
import '../widgets/role_button.dart';

class RoleSelectionScreen extends StatelessWidget {
  final Function(String) onSelectRole;

  const RoleSelectionScreen({Key? key, required this.onSelectRole}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFE3F2FD), Color(0xFFC5CAE9)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Smart To-Do App',
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFF1A237E)),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Choose your role to continue.',
                    style: TextStyle(fontSize: 18, color: Colors.black54),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 48),
                  RoleButton(
                    label: 'Admin (Child)',
                    icon: Icons.admin_panel_settings,
                    color: Colors.blue.shade700,
                    onPressed: () => onSelectRole('admin'),
                  ),
                  const SizedBox(height: 24),
                  RoleButton(
                    label: 'User (Parent)',
                    icon: Icons.person,
                    color: Colors.green.shade700,
                    onPressed: () => onSelectRole('user'),
                  ),
                  const SizedBox(height: 64),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
