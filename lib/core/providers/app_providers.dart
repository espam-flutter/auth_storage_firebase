import 'package:auth_storage_firebase/data/datasources/firebase_auth_datasource.dart'; // [Firebase Auth]
import 'package:auth_storage_firebase/data/repositories/auth_repository.dart';
import 'package:auth_storage_firebase/ui/viewmodels/auth_view_model.dart';
import 'package:auth_storage_firebase/data/datasources/firebase_storage_datasource.dart'; // [Firebase Storage]
import 'package:auth_storage_firebase/data/datasources/image_picker_datasource.dart';
import 'package:auth_storage_firebase/data/repositories/image_picker_repository.dart';
import 'package:auth_storage_firebase/data/repositories/profile_repository.dart';
import 'package:auth_storage_firebase/ui/viewmodels/profile_view_model.dart';
import 'package:firebase_auth/firebase_auth.dart'; // [Firebase Auth]
import 'package:firebase_storage/firebase_storage.dart'; // [Firebase Storage]
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

List<SingleChildWidget> buildAppProviders() {
  return [
    Provider<FirebaseAuth>(
      create: (_) => FirebaseAuth.instance,
    ), // [Firebase Auth] Singleton inyectado en el árbol
    Provider<FirebaseStorage>(
      create: (_) => FirebaseStorage.instance,
    ), // [Firebase Storage] Singleton inyectado en el árbol
    Provider<ImagePicker>(create: (_) => ImagePicker()),
    ProxyProvider<FirebaseAuth, FirebaseAuthDataSource>(
      // [Firebase Auth]
      update: (_, auth, _) => FirebaseAuthDataSource(auth), // [Firebase Auth]
    ),
    ProxyProvider<FirebaseAuthDataSource, AuthRepository>(
      update: (_, dataSource, _) => AuthRepository(dataSource),
    ),
    ChangeNotifierProvider<AuthViewModel>(
      create: (context) => AuthViewModel(
        authRepository: context.read<AuthRepository>(),
        firebaseAuth: context.read<FirebaseAuth>(), // [Firebase Auth]
      )..init(),
    ),
    ProxyProvider<FirebaseStorage, FirebaseStorageDataSource>(
      // [Firebase Storage]
      update: (_, storage, _) =>
          FirebaseStorageDataSource(storage), // [Firebase Storage]
    ),
    ProxyProvider<ImagePicker, ImagePickerDataSource>(
      update: (_, picker, _) => ImagePickerDataSource(picker),
    ),
    ProxyProvider<FirebaseStorageDataSource, ProfileRepository>(
      // [Firebase Storage]
      update: (_, dataSource, _) => ProfileRepository(dataSource),
    ),
    ProxyProvider<ImagePickerDataSource, ImagePickerRepository>(
      update: (_, dataSource, _) => ImagePickerRepository(dataSource),
    ),
    ChangeNotifierProvider<ProfileViewModel>(
      create: (context) => ProfileViewModel(
        profileRepository: context.read<ProfileRepository>(),
        imagePickerRepository: context.read<ImagePickerRepository>(),
        authRepository: context.read<AuthRepository>(),
      ),
    ),
  ];
}
