import 'package:json2dart_safe/json2dart.dart';

class SpreadUserModel{
  String? createdAt;
  String? logo;
  String? nickName;
  int? userId;

  SpreadUserModel({this.createdAt,this.logo,this.nickName,this.userId,});

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('createdAt',this.createdAt)
      ..put('logo',this.logo)
      ..put('nickName',this.nickName)
      ..put('userId',this.userId);
  }

  SpreadUserModel.fromJson(Map<String, dynamic> json) {
    this.createdAt=json.asString('createdAt');
    this.logo=json.asString('logo');
    this.nickName=json.asString('nickName');
    this.userId=json.asInt('userId');
  }

  static SpreadUserModel toBean(Map<String, dynamic> json) => SpreadUserModel.fromJson(json);
}