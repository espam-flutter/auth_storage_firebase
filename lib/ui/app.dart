import 'package:auth_storage_firebase/ui/app_theme.dart';
import 'package:auth_storage_firebase/ui/router/session_router.dart';
import 'package:flutter/material.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Auth & Storage Firebase',
      theme: AppTheme.light,
      debugShowCheckedModeBanner: false,
      home: const SessionRouter(),
    );
  }
}
