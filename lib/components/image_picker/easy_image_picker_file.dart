import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';

class EasyImagePickerFile {
  final PlatformFile? platformFile;
  String? get name => platformFile?.name;
  String? get path => platformFile?.path;

  Uint8List? get bytes => platformFile?.bytes;

  EasyImagePickerFile(this.platformFile);
}
