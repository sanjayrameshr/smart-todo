import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'screens/role_selection_screen.dart';
import 'screens/admin_view/admin_view.dart';
import 'screens/user_view/user_view.dart';
import 'api/auth_service.dart';
import 'utils/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // IMPORTANT: Replace with your actual Firebase project configuration
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyALpczbCIO7OwWzZ0rr0IoAywIcZRWtkVg",
      appId: "1:48800217786:android:83ad79dc79782bebb8e083",
      messagingSenderId: "48800217786",
      projectId: "smart-to-do-app-910fa",
    ),
  );
  runApp(const SmartToDoApp());
}

class SmartToDoApp extends StatelessWidget {
  const SmartToDoApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart To-Do',
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      home: const AuthWrapper(),
    );
  }
}

class AuthWrapper extends StatefulWidget {
  const AuthWrapper({Key? key}) : super(key: key);

  @override
  _AuthWrapperState createState() => _AuthWrapperState();
}

class _AuthWrapperState extends State<AuthWrapper> {
  final AuthService _authService = AuthService();
  String? _userRole;

  @override
  void initState() {
    super.initState();
    _authService.signInAnonymously();
  }

  void _selectRole(String role) {
    setState(() {
      _userRole = role;
    });
  }

  void _switchRole() {
    setState(() {
      _userRole = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: _authService.authStateChanges,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.hasData) {
          final user = snapshot.data!;
          if (_userRole == null) {
            return RoleSelectionScreen(onSelectRole: _selectRole);
          }

          const String sharedUserId = 'elderly_parent_1'; // Hardcoded for demo

          if (_userRole == 'admin') {
            return AdminView(
              adminId: user.uid,
              targetUserId: sharedUserId,
              onSwitchRole: _switchRole,
            );
          } else {
            return UserView(
              userId: sharedUserId,
              onSwitchRole: _switchRole,
            );
          }
        }
        
        // If no user, show loading or a login screen
        return const Scaffold(
          body: Center(child: CircularProgressIndicator()),
        );
      },
    );
  }
}
