import 'package:json2dart_safe/json2dart.dart';

class InterestTypeModel{
  String? interestTitle;
  String? coverImg;
  bool? recommend;

  InterestTypeModel({this.interestTitle,this.coverImg,this.recommend,});

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('interestTitle',this.interestTitle)
      ..put('coverImg',this.coverImg)
      ..put('recommend',this.recommend);
  }

  InterestTypeModel.fromJson(Map<String, dynamic> json) {
    this.interestTitle=json.asString('interestTitle');
    this.coverImg=json.asString('coverImg');
    this.recommend=json.asBool('recommend');
  }

  static InterestTypeModel toBean(Map<String, dynamic> json) => InterestTypeModel.fromJson(json);
}