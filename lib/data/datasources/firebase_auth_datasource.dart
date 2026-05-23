import 'package:firebase_auth/firebase_auth.dart'; // [Firebase Auth]

class FirebaseAuthDataSource {
  const FirebaseAuthDataSource(this._firebaseAuth); // [Firebase Auth]

  final FirebaseAuth
  _firebaseAuth; // [Firebase Auth] Instancia del servicio de autenticación

  Stream<User?> authStateChanges() => _firebaseAuth
      .authStateChanges(); // [Firebase Auth] Escucha cambios de sesión

  Future<UserCredential> signIn({
    required String email,
    required String password,
  }) {
    return _firebaseAuth.signInWithEmailAndPassword(
      // [Firebase Auth] Inicio de sesión con email/contraseña
      email: email,
      password: password,
    );
  }

  Future<UserCredential> signUp({
    required String email,
    required String password,
  }) {
    return _firebaseAuth.createUserWithEmailAndPassword(
      // [Firebase Auth] Registro de nuevo usuario
      email: email,
      password: password,
    );
  }

  Future<void> signOut() =>
      _firebaseAuth.signOut(); // [Firebase Auth] Cierra la sesión actual
}
