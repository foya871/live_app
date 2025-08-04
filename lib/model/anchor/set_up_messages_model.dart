import 'package:json2dart_safe/json2dart.dart';

class SetUpMessagesModel {
  String? id;
  String? title; //文字
  String? path; //语音路径
  int? second; //语音时长
  int? type; // 1-文字，2-语音
  int? size; // 语音大小
  String? md5;

  SetUpMessagesModel({
    this.id,
    this.title,
    this.path,
    this.second,
    this.type,
    this.size,
    this.md5,
  });

  // 手动深拷贝
  SetUpMessagesModel copyWith({
    String? id,
    String? title,
    String? path,
    int? second,
    int? type,
    int? size,
    String? md5,
  }) {
    return SetUpMessagesModel(
      id: id ?? this.id,
      title: title ?? this.title,
      path: path ?? this.path,
      second: second ?? this.second,
      type: type ?? this.type,
      size: size ?? this.size,
      md5: md5 ?? this.md5,
    );
  }

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('id', this.id)
      ..put('title', this.title)
      ..put('path', this.path)
      ..put('second', this.second)
      ..put('type', this.type)
      ..put('size', this.size)
      ..put('md5', this.md5);
  }

  SetUpMessagesModel.fromJson(Map<String, dynamic> json) {
    this.id = json.asString('id');
    this.title = json.asString('title');
    this.path = json.asString('path');
    this.second = json.asInt('second');
    this.type = json.asInt('type');
    this.size = json.asInt('size');
    this.md5 = json.asString('md5');
  }

  static SetUpMessagesModel toBean(Map<String, dynamic> json) =>
      SetUpMessagesModel.fromJson(json);
}
