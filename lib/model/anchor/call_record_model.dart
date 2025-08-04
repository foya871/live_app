import 'package:json2dart_safe/json2dart.dart';

class CallRecordModel {
  String? age;
  double? amount;
  double? diamond;
  int? callDuration;
  String? coverImg;
  double? fansGroupBackRate;
  String? job;
  int? payType;
  bool? showFace;
  String? title;
  String? nickName;
  List<String>? userTags;
  int? type;
  int? unitPrice;
  int? userId;

  CallRecordModel({
    this.age,
    this.amount,
    this.diamond,
    this.callDuration,
    this.coverImg,
    this.nickName,
    this.fansGroupBackRate,
    this.job,
    this.userTags,
    this.payType,
    this.showFace,
    this.title,
    this.type,
    this.unitPrice,
    this.userId,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('age', this.age)
      ..put('amount', this.amount)
      ..put('diamond', this.diamond)
      ..put('callDuration', this.callDuration)
      ..put('coverImg', this.coverImg)
      ..put('nickName', this.nickName)
      ..put('fansGroupBackRate', this.fansGroupBackRate)
      ..put('job', this.job)
      ..put('userTags', this.userTags)
      ..put('payType', this.payType)
      ..put('showFace', this.showFace)
      ..put('title', this.title)
      ..put('type', this.type)
      ..put('unitPrice', this.unitPrice)
      ..put('userId', this.userId);
  }

  CallRecordModel.fromJson(Map<String, dynamic> json) {
    this.age = json.asString('age');
    this.amount = json.asDouble('amount');
    this.diamond = json.asDouble('diamond');
    this.callDuration = json.asInt('callDuration');
    this.coverImg = json.asString('coverImg');
    this.fansGroupBackRate = json.asDouble('fansGroupBackRate');
    this.job = json.asString('job');
    this.userTags = json.asList<String>('userTags', null);
    this.nickName = json.asString('nickName');
    this.payType = json.asInt('payType');
    this.showFace = json.asBool('showFace');
    this.title = json.asString('title');
    this.type = json.asInt('type');
    this.unitPrice = json.asInt('unitPrice');
    this.userId = json.asInt('userId');
  }

  static CallRecordModel toBean(Map<String, dynamic> json) =>
      CallRecordModel.fromJson(json);
}
