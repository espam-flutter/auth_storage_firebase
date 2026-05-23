import 'package:auth_storage_firebase/data/models/failures.dart';
import 'package:auth_storage_firebase/data/models/app_user.dart';
import 'package:auth_storage_firebase/data/repositories/auth_repository.dart';
import 'package:auth_storage_firebase/data/repositories/image_picker_repository.dart';
import 'package:auth_storage_firebase/data/repositories/profile_repository.dart';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';

class ProfileViewModel extends ChangeNotifier {
  ProfileViewModel({
    required ProfileRepository profileRepository,
    required ImagePickerRepository imagePickerRepository,
    required AuthRepository authRepository,
  }) : _profileRepository = profileRepository,
       _imagePickerRepository = imagePickerRepository,
       _authRepository = authRepository;

  final ProfileRepository _profileRepository;
  final ImagePickerRepository _imagePickerRepository;
  final AuthRepository _authRepository;

  bool isLoadingPhoto = false;
  bool isUploading = false;
  double? uploadProgress;
  String? photoUrl;
  String? errorMessage;
  Uint8List? localPreviewBytes;

  Future<void> loadPhoto(String uid) async {
    isLoadingPhoto = true;
    errorMessage = null;
    notifyListeners();

    try {
      photoUrl = await _profileRepository.getProfilePhotoUrl(uid);
      isLoadingPhoto = false;
      notifyListeners();
    } on StorageFailure catch (e) {
      isLoadingPhoto = false;
      errorMessage = e.message;
      notifyListeners();
    }
  }

  Future<void> pickAndUpload({
    required AppUser user,
    required ImageSource source,
  }) async {
    errorMessage = null;
    notifyListeners();

    try {
      final bytes = await _imagePickerRepository.pickImage(source);
      if (bytes == null) {
        return;
      }

      localPreviewBytes = bytes;
      isUploading = true;
      uploadProgress = 0;
      notifyListeners();

      photoUrl = await _profileRepository.uploadProfilePhoto(
        uid: user.uid,
        imageBytes: bytes,
        onProgress: (progress) {
          uploadProgress = progress;
          notifyListeners();
        },
      );

      isUploading = false;
      uploadProgress = 1;
      localPreviewBytes = null;
      notifyListeners();
    } on ImagePickerFailure catch (e) {
      _resetUpload(error: e.message);
    } on StorageFailure catch (e) {
      _resetUpload(error: e.message);
    } catch (_) {
      _resetUpload(error: 'Error al subir la imagen.');
    }
  }

  Future<void> signOut() async {
    await _authRepository.signOut();
    reset();
  }

  void reset() {
    isLoadingPhoto = false;
    isUploading = false;
    uploadProgress = null;
    photoUrl = null;
    errorMessage = null;
    localPreviewBytes = null;
    notifyListeners();
  }

  void _resetUpload({required String error}) {
    isUploading = false;
    uploadProgress = null;
    localPreviewBytes = null;
    errorMessage = error;
    notifyListeners();
  }
}
