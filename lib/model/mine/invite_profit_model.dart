import 'package:json2dart_safe/json2dart.dart';

class InviteProfitModel{
  int? brokerage;
  List<UserTrans>? userTrans;

  InviteProfitModel({this.brokerage,this.userTrans,});

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('brokerage',this.brokerage)
      ..put('userTrans', this.userTrans?.map((v)=>v.toJson()).toList());
  }

  InviteProfitModel.fromJson(Map<String, dynamic> json) {
    this.brokerage=json.asInt('brokerage');
    this.userTrans=json.asList<UserTrans>('userTrans',(v)=>UserTrans.fromJson(v as Map<String, dynamic>));
  }

  static InviteProfitModel toBean(Map<String, dynamic> json) => InviteProfitModel.fromJson(json);
}

class UserTrans{
  int? amount;
  int? balanceSurplus;
  int? callDuration;
  String? chCode;
  String? createdAt;
  int? currencyType;
  int? deductAmount;
  String? device;
  int? diamondSurplus;
  int? giveGold;
  int? goldSurplus;
  bool? isFirstReVip;
  String? logo;
  int? mark;
  String? nikeName;
  int? operatorId;
  int? ownerId;
  String? ownerLogo;
  String? ownerNickName;
  int? ownerPayMoney;
  int? payType;
  int? productId;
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

  UserTrans({this.amount,this.balanceSurplus,this.callDuration,this.chCode,this.createdAt,this.currencyType,this.deductAmount,this.device,this.diamondSurplus,this.giveGold,this.goldSurplus,this.isFirstReVip,this.logo,this.mark,this.nikeName,this.operatorId,this.ownerId,this.ownerLogo,this.ownerNickName,this.ownerPayMoney,this.payType,this.productId,this.productName,this.rechargeMoney,this.remark,this.status,this.title,this.tradeNo,this.tranSource,this.tranType,this.updatedAt,this.userId,this.userRegAt,});

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('amount',this.amount)
      ..put('balanceSurplus',this.balanceSurplus)
      ..put('callDuration',this.callDuration)
      ..put('chCode',this.chCode)
      ..put('createdAt',this.createdAt)
      ..put('currencyType',this.currencyType)
      ..put('deductAmount',this.deductAmount)
      ..put('device',this.device)
      ..put('diamondSurplus',this.diamondSurplus)
      ..put('giveGold',this.giveGold)
      ..put('goldSurplus',this.goldSurplus)
      ..put('isFirstReVip',this.isFirstReVip)
      ..put('logo',this.logo)
      ..put('mark',this.mark)
      ..put('nikeName',this.nikeName)
      ..put('operatorId',this.operatorId)
      ..put('ownerId',this.ownerId)
      ..put('ownerLogo',this.ownerLogo)
      ..put('ownerNickName',this.ownerNickName)
      ..put('ownerPayMoney',this.ownerPayMoney)
      ..put('payType',this.payType)
      ..put('productId',this.productId)
      ..put('productName',this.productName)
      ..put('rechargeMoney',this.rechargeMoney)
      ..put('remark',this.remark)
      ..put('status',this.status)
      ..put('title',this.title)
      ..put('tradeNo',this.tradeNo)
      ..put('tranSource',this.tranSource)
      ..put('tranType',this.tranType)
      ..put('updatedAt',this.updatedAt)
      ..put('userId',this.userId)
      ..put('userRegAt',this.userRegAt);
  }

  UserTrans.fromJson(Map<String, dynamic> json) {
    this.amount=json.asInt('amount');
    this.balanceSurplus=json.asInt('balanceSurplus');
    this.callDuration=json.asInt('callDuration');
    this.chCode=json.asString('chCode');
    this.createdAt=json.asString('createdAt');
    this.currencyType=json.asInt('currencyType');
    this.deductAmount=json.asInt('deductAmount');
    this.device=json.asString('device');
    this.diamondSurplus=json.asInt('diamondSurplus');
    this.giveGold=json.asInt('giveGold');
    this.goldSurplus=json.asInt('goldSurplus');
    this.isFirstReVip=json.asBool('isFirstReVip');
    this.logo=json.asString('logo');
    this.mark=json.asInt('mark');
    this.nikeName=json.asString('nikeName');
    this.operatorId=json.asInt('operatorId');
    this.ownerId=json.asInt('ownerId');
    this.ownerLogo=json.asString('ownerLogo');
    this.ownerNickName=json.asString('ownerNickName');
    this.ownerPayMoney=json.asInt('ownerPayMoney');
    this.payType=json.asInt('payType');
    this.productId=json.asInt('productId');
    this.productName=json.asString('productName');
    this.rechargeMoney=json.asInt('rechargeMoney');
    this.remark=json.asString('remark');
    this.status=json.asInt('status');
    this.title=json.asString('title');
    this.tradeNo=json.asString('tradeNo');
    this.tranSource=json.asInt('tranSource');
    this.tranType=json.asInt('tranType');
    this.updatedAt=json.asString('updatedAt');
    this.userId=json.asInt('userId');
    this.userRegAt=json.asString('userRegAt');
  }
}