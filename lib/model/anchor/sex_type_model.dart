import 'package:json2dart_safe/json2dart.dart';

class SexTypeModel {
  String? coverImg;
  String? interestTitle;
  bool? recommend;
  String? thumbnail;
  String? notSelected;
  SexTypeModel({
    this.coverImg,
    this.interestTitle,
    this.recommend,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('coverImg', this.coverImg)
      ..put('interestTitle', this.interestTitle)
      ..put('thumbnail', this.thumbnail)
      ..put('notSelected', this.notSelected)
      ..put('recommend', this.recommend);
  }

  SexTypeModel.fromJson(Map<String, dynamic> json) {
    this.coverImg = json.asString('coverImg');
    this.interestTitle = json.asString('interestTitle');
    this.thumbnail = json.asString('thumbnail');
    this.notSelected = json.asString('notSelected');
    this.recommend = json.asBool('recommend');
  }

  static SexTypeModel toBean(Map<String, dynamic> json) =>
      SexTypeModel.fromJson(json);
}
