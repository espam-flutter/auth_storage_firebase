import 'package:auth_storage_firebase/data/models/app_user.dart';
import 'package:firebase_auth/firebase_auth.dart'; // [Firebase Auth]

abstract final class FirebaseUserMapper {
  static AppUser? toAppUser(User? user) {
    // [Firebase Auth] Mapea el modelo del SDK al dominio de la app
    if (user == null) {
      return null;
    }
    final email = user.email;
    if (email == null || email.isEmpty) {
      return null;
    }
    return AppUser(
      uid: user.uid,
      email: email,
    ); // [Firebase Auth] uid y email provienen de Firebase User
  }
}
