import 'dart:typed_data';

import 'package:firebase_storage/firebase_storage.dart'; // [Firebase Storage]

class FirebaseStorageDataSource {
  const FirebaseStorageDataSource(this._storage); // [Firebase Storage]

  final FirebaseStorage _storage; // [Firebase Storage] Instancia del servicio de almacenamiento

  Reference _profileRef(String uid) => // [Firebase Storage] Referencia al archivo de foto de perfil
      _storage.ref().child('profiles/$uid.jpg'); // [Firebase Storage]

  Future<String?> getDownloadUrl(String uid) async {
    try {
      return await _profileRef(uid).getDownloadURL(); // [Firebase Storage] Obtiene URL pública de descarga
    } on FirebaseException catch (e) { // [Firebase Storage]
      if (e.code == 'object-not-found') {
        return null;
      }
      rethrow;
    }
  }

  Future<String> uploadProfileImage({
    required String uid,
    required Uint8List bytes,
    void Function(double progress)? onProgress,
  }) async {
    final ref = _profileRef(uid); // [Firebase Storage]
    final metadata = SettableMetadata(contentType: 'image/jpeg'); // [Firebase Storage] Metadatos del archivo
    final uploadTask = ref.putData(bytes, metadata); // [Firebase Storage] Sube los bytes al bucket

    await for (final snapshot in uploadTask.snapshotEvents) { // [Firebase Storage] Progreso de la subida
      final total = snapshot.totalBytes;
      if (total > 0) {
        onProgress?.call(snapshot.bytesTransferred / total);
      }
    }

    await uploadTask; // [Firebase Storage] Espera a que termine la subida
    return ref.getDownloadURL(); // [Firebase Storage] Devuelve la URL de la imagen subida
  }
}
