import 'package:json2dart_safe/json2dart.dart';

class AnchorHotRankModel {
  String? recordTime;
  String? logo;
  int? userId;
  String? nickName;
  int? giftNum;
  int? charmValue;
  double? amount;

  AnchorHotRankModel.fromJson(Map<String, dynamic> json) {
    this.recordTime = json.asString('recordTime');
    this.logo = json.asString('logo');
    this.userId = json.asInt('userId');
    this.nickName = json.asString('nickName');
    this.charmValue = json.asInt('charmValue');
    this.giftNum = json.asInt('giftNum');
    this.amount = json.asDouble('amount');
  }

  static AnchorHotRankModel toBean(Map<String, dynamic> json) =>
      AnchorHotRankModel.fromJson(json);
}
