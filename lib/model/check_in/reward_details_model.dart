import 'package:json2dart_safe/json2dart.dart';

import 'check_in_gift_model.dart';

class RewardDetailsModel {
  String? id;
  int? userId;
  int? type;
  int? taskCode;
  String? rewardName;
  String? rewardTime;
  List<CheckInGiftModel>? giftList;
  int? taskStatus;
  String? createdAt;
  String? updatedAt;

  RewardDetailsModel({
    this.id,
    this.userId,
    this.type,
    this.taskCode,
    this.rewardName,
    this.rewardTime,
    this.giftList,
    this.taskStatus,
    this.createdAt,
    this.updatedAt,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('id', this.id)
      ..put('userId', this.userId)
      ..put('type', this.type)
      ..put('taskCode', this.taskCode)
      ..put('rewardName', this.rewardName)
      ..put('rewardTime', this.rewardTime)
      ..put('giftList', this.giftList?.map((v) => v.toJson()).toList())
      ..put('taskStatus', this.taskStatus)
      ..put('createdAt', this.createdAt)
      ..put('updatedAt', this.updatedAt);
  }

  RewardDetailsModel.fromJson(Map<String, dynamic> json) {
    this.id = json.asString('id');
    this.userId = json.asInt('userId');
    this.type = json.asInt('type');
    this.taskCode = json.asInt('taskCode');
    this.rewardName = json.asString('rewardName');
    this.rewardTime = json.asString('rewardTime');
    giftList = json.asList<CheckInGiftModel>('giftList',
        (v) => CheckInGiftModel.fromJson(Map<String, dynamic>.from(v)));
    this.taskStatus = json.asInt('taskStatus');
    this.createdAt = json.asString('createdAt');
    this.updatedAt = json.asString('updatedAt');
  }

  static RewardDetailsModel toBean(Map<String, dynamic> json) =>
      RewardDetailsModel.fromJson(json);
}
