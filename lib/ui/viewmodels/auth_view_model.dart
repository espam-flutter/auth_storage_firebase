import 'dart:async';

import 'package:auth_storage_firebase/data/models/failures.dart';
import 'package:auth_storage_firebase/data/models/firebase_user_mapper.dart'; // [Firebase Auth]
import 'package:auth_storage_firebase/data/models/app_user.dart';
import 'package:auth_storage_firebase/data/repositories/auth_repository.dart';
import 'package:firebase_auth/firebase_auth.dart'; // [Firebase Auth]
import 'package:flutter/foundation.dart';

enum AuthMode { signIn, signUp }

class AuthViewModel extends ChangeNotifier {
  AuthViewModel({
    required AuthRepository authRepository,
    required FirebaseAuth firebaseAuth, // [Firebase Auth]
  }) : _authRepository = authRepository,
       _firebaseAuth = firebaseAuth; // [Firebase Auth]

  final AuthRepository _authRepository;
  final FirebaseAuth
  _firebaseAuth; // [Firebase Auth] Acceso directo al usuario en sesión

  StreamSubscription<AppUser?>? _authSubscription;

  AppUser? _streamUser;
  bool isLoading = false;
  AuthMode mode = AuthMode.signIn;
  String? errorMessage;

  AppUser? get user =>
      _streamUser ??
      FirebaseUserMapper.toAppUser(
        _firebaseAuth.currentUser,
      ); // [Firebase Auth] Usuario actual si el stream aún no emitió

  void init() {
    _authSubscription = _authRepository.authStateChanges().listen((appUser) {
      _streamUser = appUser;
      notifyListeners();
    });
  }

  void toggleMode() {
    mode = mode == AuthMode.signIn ? AuthMode.signUp : AuthMode.signIn;
    errorMessage = null;
    notifyListeners();
  }

  Future<void> submit({required String email, required String password}) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final AppUser authenticatedUser;
      if (mode == AuthMode.signIn) {
        authenticatedUser = await _authRepository.signIn(
          email: email,
          password: password,
        );
      } else {
        authenticatedUser = await _authRepository.signUp(
          email: email,
          password: password,
        );
      }
      _streamUser = authenticatedUser;
      isLoading = false;
      notifyListeners();
    } on AuthFailure catch (e) {
      isLoading = false;
      errorMessage = e.message;
      notifyListeners();
    } catch (_) {
      isLoading = false;
      errorMessage = 'Ocurrió un error inesperado. Intenta de nuevo.';
      notifyListeners();
    }
  }

  Future<void> signOut() => _authRepository.signOut();

  @override
  void dispose() {
    unawaited(_authSubscription?.cancel());
    super.dispose();
  }
}
