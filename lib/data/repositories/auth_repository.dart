import 'package:auth_storage_firebase/data/models/failures.dart';
import 'package:auth_storage_firebase/data/datasources/firebase_auth_datasource.dart'; // [Firebase Auth]
import 'package:auth_storage_firebase/data/models/firebase_user_mapper.dart'; // [Firebase Auth]
import 'package:auth_storage_firebase/data/models/app_user.dart';
import 'package:firebase_auth/firebase_auth.dart'; // [Firebase Auth]

class AuthRepository {
  AuthRepository(this._dataSource);

  final FirebaseAuthDataSource _dataSource;

  Stream<AppUser?> authStateChanges() {
    return _dataSource.authStateChanges().map(
      FirebaseUserMapper.toAppUser,
    ); // [Firebase Auth] Convierte User? a AppUser?
  }

  Future<AppUser> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _dataSource.signIn(
        email: email.trim(),
        password: password,
      );
      return _requireUser(credential.user);
    } on FirebaseAuthException catch (e) {
      // [Firebase Auth]
      throw AuthFailure(_mapFirebaseMessage(e)); // [Firebase Auth]
    }
  }

  Future<AppUser> signUp({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _dataSource.signUp(
        email: email.trim(),
        password: password,
      );
      return _requireUser(credential.user);
    } on FirebaseAuthException catch (e) {
      // [Firebase Auth]
      throw AuthFailure(_mapFirebaseMessage(e)); // [Firebase Auth]
    }
  }

  Future<void> signOut() => _dataSource.signOut(); // [Firebase Auth]

  AppUser _requireUser(User? user) {
    // [Firebase Auth]
    final mapped = FirebaseUserMapper.toAppUser(user); // [Firebase Auth]
    if (mapped == null) {
      throw const AuthFailure('No se pudo obtener el usuario autenticado.');
    }
    return mapped;
  }

  String _mapFirebaseMessage(FirebaseAuthException exception) {
    // [Firebase Auth] Traduce códigos de error del SDK
    return switch (exception.code) {
      'invalid-email' => 'El correo electrónico no es válido.',
      'user-disabled' => 'Esta cuenta ha sido deshabilitada.',
      'user-not-found' => 'No existe una cuenta con este correo.',
      'wrong-password' => 'La contraseña es incorrecta.',
      'email-already-in-use' => 'Este correo ya está registrado.',
      'weak-password' => 'La contraseña es demasiado débil.',
      'invalid-credential' => 'Credenciales inválidas.',
      _ => exception.message ?? 'Error de autenticación.',
    };
  }
}
