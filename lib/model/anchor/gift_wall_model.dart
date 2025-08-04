import 'package:json2dart_safe/json2dart.dart';

class GiftWallModel {
  String? createdAt;
  String? giftImg;
  String? giftName;
  String? id;
  String? sendLogo;
  String? sendNickName;
  int? sendUserId;
  String? updatedAt;
  int? userId;

  GiftWallModel({
    this.createdAt,
    this.giftImg,
    this.giftName,
    this.id,
    this.sendLogo,
    this.sendNickName,
    this.sendUserId,
    this.updatedAt,
    this.userId,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('createdAt', this.createdAt)
      ..put('giftImg', this.giftImg)
      ..put('giftName', this.giftName)
      ..put('id', this.id)
      ..put('sendLogo', this.sendLogo)
      ..put('sendNickName', this.sendNickName)
      ..put('sendUserId', this.sendUserId)
      ..put('updatedAt', this.updatedAt)
      ..put('userId', this.userId);
  }

  GiftWallModel.fromJson(Map<String, dynamic> json) {
    this.createdAt = json.asString('createdAt');
    this.giftImg = json.asString('giftImg');
    this.giftName = json.asString('giftName');
    this.id = json.asString('id');
    this.sendLogo = json.asString('sendLogo');
    this.sendNickName = json.asString('sendNickName');
    this.sendUserId = json.asInt('sendUserId');
    this.updatedAt = json.asString('updatedAt');
    this.userId = json.asInt('userId');
  }

  static GiftWallModel toBean(Map<String, dynamic> json) =>
      GiftWallModel.fromJson(json);
}
