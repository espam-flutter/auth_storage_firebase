import 'package:auth_storage_firebase/ui/viewmodels/auth_view_model.dart';
import 'package:auth_storage_firebase/ui/screens/auth_screen.dart';
import 'package:auth_storage_firebase/ui/screens/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// Enruta a Auth o Profile según la sesión activa.
class SessionRouter extends StatelessWidget {
  const SessionRouter({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthViewModel>().user;

    if (user == null) {
      return const AuthScreen();
    }

    return ProfileScreen(user: user);
  }
}
