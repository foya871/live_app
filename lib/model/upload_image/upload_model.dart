import 'dart:typed_data';

enum UploadStatus { initial, queuing, uploading, success, error }

class UploadModel {
  String path;
  UploadStatus status;
  double progress;
  Uint8List bytes;

  UploadModel({
    required this.path,
    required this.status,
    required this.progress,
    required this.bytes,
  });

  forJson(Map<String, dynamic> json) {
    this.path = json['path'];
    this.status = json['status'];
    this.progress = json['progress'];
    this.bytes = json['bytes'];
  }

  Map<String, dynamic> toJson() {
    return {
      'path': this.path,
      'status': this.status,
      'progress': this.progress,
      'bytes': this.bytes,
    };
  }
}
