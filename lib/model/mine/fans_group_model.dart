import 'package:json2dart_safe/json2dart.dart';

class FansGroupModel{
  bool? expired;
  int? fansGroupNum;
  String? groupAvatar;
  int? groupId;
  String? groupName;
  String? expiredTime;
  bool? isJoin;
  String? tencentGroupId;
  int? ticketType;
  int? userId;

  FansGroupModel({this.expired,this.fansGroupNum,this.groupAvatar,this.groupId,this.groupName,this.expiredTime,this.isJoin,this.tencentGroupId,this.ticketType,this.userId,});

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('expired',this.expired)
      ..put('fansGroupNum',this.fansGroupNum)
      ..put('groupAvatar',this.groupAvatar)
      ..put('groupId',this.groupId)
      ..put('groupName',this.groupName)
      ..put('expiredTime',this.expiredTime)
      ..put('isJoin',this.isJoin)
      ..put('tencentGroupId',this.tencentGroupId)
      ..put('ticketType',this.ticketType)
      ..put('userId',this.userId);
  }

  FansGroupModel.fromJson(Map<String, dynamic> json) {
    this.expired=json.asBool('expired');
    this.fansGroupNum=json.asInt('fansGroupNum');
    this.groupAvatar=json.asString('groupAvatar');
    this.groupId=json.asInt('groupId');
    this.groupName=json.asString('groupName');
    this.expiredTime=json.asString('expiredTime');
    this.isJoin=json.asBool('isJoin');
    this.tencentGroupId=json.asString('tencentGroupId');
    this.ticketType=json.asInt('ticketType');
    this.userId=json.asInt('userId');
  }

  static FansGroupModel toBean(Map<String, dynamic> json) => FansGroupModel.fromJson(json);
}