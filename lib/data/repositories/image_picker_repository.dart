import 'dart:typed_data';

import 'package:auth_storage_firebase/data/models/failures.dart';
import 'package:auth_storage_firebase/data/datasources/image_picker_datasource.dart';
import 'package:image_picker/image_picker.dart';

class ImagePickerRepository {
  ImagePickerRepository(this._dataSource);

  final ImagePickerDataSource _dataSource;

  Future<Uint8List?> pickImage(ImageSource source) async {
    try {
      return await _dataSource.pickImage(source);
    } catch (_) {
      throw const ImagePickerFailure('No se pudo seleccionar la imagen.');
    }
  }
}
