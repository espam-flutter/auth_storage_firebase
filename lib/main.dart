import 'package:auth_storage_firebase/ui/app.dart';
import 'package:auth_storage_firebase/core/providers/app_providers.dart';
import 'package:auth_storage_firebase/data/firebase_options.dart'; // [Firebase Core]
import 'package:firebase_core/firebase_core.dart'; // [Firebase Core]
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    // [Firebase Core] Inicializa el SDK con las credenciales del proyecto
    options: DefaultFirebaseOptions.currentPlatform, // [Firebase Core]
  );
  runApp(MultiProvider(providers: buildAppProviders(), child: const App()));
}
