import 'package:json2dart_safe/json2dart.dart';

class RecordModel {
  double? amount;
  int? balanceSurplus;
  int? callDuration;
  String? chCode;
  String? createdAt;
  int? currencyType;
  double? deductAmount;
  String? desc;
  String? device;
  int? giveGold;
  double? goldSurplus;
  double? diamondSurplus;
  bool? isFirstReVip;
  String? logo;
  double? mark;
  String? nikeName;
  int? operatorId;
  int? ownerId;
  String? ownerLogo;
  String? ownerNickName;
  String? ownerPayMoney;
  int? payType;
  String? productId;
  String? productName;
  int? rechargeMoney;
  String? remark;
  int? status;
  String? title;
  String? tradeNo;
  int? tranSource;
  int? tranType;
  String? updatedAt;
  int? userId;
  String? userRegAt;

  RecordModel({
    this.amount,
    this.balanceSurplus,
    this.callDuration,
    this.chCode,
    this.createdAt,
    this.currencyType,
    this.deductAmount,
    this.desc,
    this.device,
    this.giveGold,
    this.goldSurplus,
    this.diamondSurplus,
    this.isFirstReVip,
    this.logo,
    this.mark,
    this.nikeName,
    this.operatorId,
    this.ownerId,
    this.ownerLogo,
    this.ownerNickName,
    this.ownerPayMoney,
    this.payType,
    this.productId,
    this.productName,
    this.rechargeMoney,
    this.remark,
    this.status,
    this.title,
    this.tradeNo,
    this.tranSource,
    this.tranType,
    this.updatedAt,
    this.userId,
    this.userRegAt,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('amount', this.amount)
      ..put('balanceSurplus', this.balanceSurplus)
      ..put('callDuration', this.callDuration)
      ..put('chCode', this.chCode)
      ..put('createdAt', this.createdAt)
      ..put('currencyType', this.currencyType)
      ..put('deductAmount', this.deductAmount)
      ..put('desc', this.desc)
      ..put('device', this.device)
      ..put('giveGold', this.giveGold)
      ..put('goldSurplus', this.goldSurplus)
      ..put('diamondSurplus', this.diamondSurplus)
      ..put('isFirstReVip', this.isFirstReVip)
      ..put('logo', this.logo)
      ..put('mark', this.mark)
      ..put('nikeName', this.nikeName)
      ..put('operatorId', this.operatorId)
      ..put('ownerId', this.ownerId)
      ..put('ownerLogo', this.ownerLogo)
      ..put('ownerNickName', this.ownerNickName)
      ..put('ownerPayMoney', this.ownerPayMoney)
      ..put('payType', this.payType)
      ..put('productId', this.productId)
      ..put('productName', this.productName)
      ..put('rechargeMoney', this.rechargeMoney)
      ..put('remark', this.remark)
      ..put('status', this.status)
      ..put('title', this.title)
      ..put('tradeNo', this.tradeNo)
      ..put('tranSource', this.tranSource)
      ..put('tranType', this.tranType)
      ..put('updatedAt', this.updatedAt)
      ..put('userId', this.userId)
      ..put('userRegAt', this.userRegAt);
  }

  RecordModel.fromJson(Map<String, dynamic> json) {
    this.amount = json.asDouble('amount');
    this.balanceSurplus = json.asInt('balanceSurplus');
    this.callDuration = json.asInt('callDuration');
    this.chCode = json.asString('chCode');
    this.createdAt = json.asString('createdAt');
    this.currencyType = json.asInt('currencyType');
    this.deductAmount = json.asDouble('deductAmount');
    this.desc = json.asString('desc');
    this.device = json.asString('device');
    this.giveGold = json.asInt('giveGold');
    this.goldSurplus = json.asDouble('goldSurplus');
    this.diamondSurplus = json.asDouble('diamondSurplus');
    this.isFirstReVip = json.asBool('isFirstReVip');
    this.logo = json.asString('logo');
    this.mark = json.asDouble('mark');
    this.nikeName = json.asString('nikeName');
    this.operatorId = json.asInt('operatorId');
    this.ownerId = json.asInt('ownerId');
    this.ownerLogo = json.asString('ownerLogo');
    this.ownerNickName = json.asString('ownerNickName');
    this.ownerPayMoney = json.asString('ownerPayMoney');
    this.payType = json.asInt('payType');
    this.productId = json.asString('productId');
    this.productName = json.asString('productName');
    this.rechargeMoney = json.asInt('rechargeMoney');
    this.remark = json.asString('remark');
    this.status = json.asInt('status');
    this.title = json.asString('title');
    this.tradeNo = json.asString('tradeNo');
    this.tranSource = json.asInt('tranSource');
    this.tranType = json.asInt('tranType');
    this.updatedAt = json.asString('updatedAt');
    this.userId = json.asInt('userId');
    this.userRegAt = json.asString('userRegAt');
  }

  static RecordModel toBean(Map<String, dynamic> json) =>
      RecordModel.fromJson(json);
}
