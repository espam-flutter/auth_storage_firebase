import 'dart:typed_data';

import 'package:image_picker/image_picker.dart';

class ImagePickerDataSource {
  const ImagePickerDataSource(this._picker);

  final ImagePicker _picker;

  Future<Uint8List?> pickImage(ImageSource source) async {
    final file = await _picker.pickImage(
      source: source,
      maxWidth: 1024,
      maxHeight: 1024,
      imageQuality: 85,
    );
    if (file == null) {
      return null;
    }
    return file.readAsBytes();
  }
}
