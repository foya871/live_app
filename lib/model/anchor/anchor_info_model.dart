import 'package:json2dart_safe/json2dart.dart';

class AnchorInfoModel {
  String? age;
  String? coverImg;
  int? gender;
  List<String>? interestType;

  ///在线状态 1-离线 2-在线 3-通话中
  int? onlineStats;
  int? payType;
  bool? showFace;
  String? title;
  String? job;
  int? unitPrice;
  bool? hasFansGroup;
  int? userType;
  int? userId;
  String? nickName;

  AnchorInfoModel(
      {this.age,
      this.coverImg,
      this.gender,
      this.interestType,
      this.onlineStats,
      this.payType,
      this.showFace,
      this.title,
      this.job,
      this.unitPrice,
      this.hasFansGroup,
      this.userType,
      this.nickName,
      this.userId});

  ///用户类型 1: app用户 2：假用户 3：主播 4: 经纪人
  bool get auth => userType == 3;

  bool get onLine => onlineStats == 2;
  bool get chating => onlineStats == 3;
  bool get offLine => onlineStats == 1;

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('age', this.age)
      ..put('userId', this.userId)
      ..put('coverImg', this.coverImg)
      ..put('gender', this.gender)
      ..put('interestType', this.interestType)
      ..put('onlineStats', this.onlineStats)
      ..put('payType', this.payType)
      ..put('showFace', this.showFace)
      ..put('title', this.title)
      ..put('job', this.job)
      ..put('unitPrice', this.unitPrice)
      ..put('userType', this.userType)
      ..put('nickName', this.nickName)
      ..put('hasFansGroup', this.hasFansGroup);
  }

  AnchorInfoModel.fromJson(Map<String, dynamic> json) {
    this.age = json.asString('age');
    this.coverImg = json.asString('coverImg');
    this.gender = json.asInt('gender');
    this.userId = json.asInt('userId');
    this.interestType = json.asList<String>('interestType') ?? [];
    this.onlineStats = json.asInt('onlineStats');
    this.payType = json.asInt('payType');
    this.showFace = json.asBool('showFace');
    this.title = json.asString('title');
    this.job = json.asString('job');
    this.unitPrice = json.asInt('unitPrice');
    this.hasFansGroup = json.asBool('hasFansGroup');
    this.userType = json.asInt('userType');
    this.nickName = json.asString('nickName');
  }

  static AnchorInfoModel toBean(Map<String, dynamic> json) =>
      AnchorInfoModel.fromJson(json);
}
