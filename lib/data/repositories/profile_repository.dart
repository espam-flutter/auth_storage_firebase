import 'dart:typed_data';

import 'package:auth_storage_firebase/data/models/failures.dart';
import 'package:auth_storage_firebase/data/datasources/firebase_storage_datasource.dart'; // [Firebase Storage]
import 'package:firebase_storage/firebase_storage.dart'; // [Firebase Storage]

class ProfileRepository {
  ProfileRepository(this._dataSource);

  final FirebaseStorageDataSource _dataSource;

  Future<String?> getProfilePhotoUrl(String uid) async {
    try {
      return await _dataSource.getDownloadUrl(uid);
    } on FirebaseException catch (e) {
      // [Firebase Storage]
      throw StorageFailure(
        e.message ?? 'No se pudo obtener la foto.',
      ); // [Firebase Storage]
    }
  }

  Future<String> uploadProfilePhoto({
    required String uid,
    required Uint8List imageBytes,
    void Function(double progress)? onProgress,
  }) async {
    try {
      return await _dataSource.uploadProfileImage(
        uid: uid,
        bytes: imageBytes,
        onProgress: onProgress,
      );
    } on FirebaseException catch (e) {
      // [Firebase Storage]
      throw StorageFailure(
        e.message ?? 'No se pudo subir la imagen.',
      ); // [Firebase Storage]
    }
  }
}
