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
    path = json['path'];
    status = json['status'];
    progress = json['progress'];
    bytes = json['bytes'];
  }

  Map<String, dynamic> toJson() {
    return {
      'path': path,
      'status': status,
      'progress': progress,
      'bytes': bytes,
    };
  }
}
