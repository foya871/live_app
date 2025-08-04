import 'package:json2dart_safe/json2dart.dart';

class UseAssetsModel {
  double? bala;
  String? createdAt;
  double? diamond;
  double? dynamicIncome;
  double? gold;
  int? goldWithdrawRatio;
  String? id;
  bool? isFirstReVip;
  int? performance;
  int? promoteBalanceTotal;
  String? pwd;
  int? rechargeTotal;
  double? totalIncome;
  String? updatedAt;
  int? userId;
  int? withdrawTotal;

  UseAssetsModel({
    this.bala,
    this.createdAt,
    this.diamond,
    this.dynamicIncome,
    this.gold,
    this.goldWithdrawRatio,
    this.id,
    this.isFirstReVip,
    this.performance,
    this.promoteBalanceTotal,
    this.pwd,
    this.rechargeTotal,
    this.totalIncome,
    this.updatedAt,
    this.userId,
    this.withdrawTotal,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('bala', this.bala)
      ..put('createdAt', this.createdAt)
      ..put('diamond', this.diamond)
      ..put('dynamicIncome', this.dynamicIncome)
      ..put('gold', this.gold)
      ..put('goldWithdrawRatio', this.goldWithdrawRatio)
      ..put('id', this.id)
      ..put('isFirstReVip', this.isFirstReVip)
      ..put('performance', this.performance)
      ..put('promoteBalanceTotal', this.promoteBalanceTotal)
      ..put('pwd', this.pwd)
      ..put('rechargeTotal', this.rechargeTotal)
      ..put('totalIncome', this.totalIncome)
      ..put('updatedAt', this.updatedAt)
      ..put('userId', this.userId)
      ..put('withdrawTotal', this.withdrawTotal);
  }

  UseAssetsModel.fromJson(Map<String, dynamic> json) {
    this.bala = json.asDouble('bala');
    this.createdAt = json.asString('createdAt');
    this.diamond = json.asDouble('diamond');
    this.dynamicIncome = json.asDouble('dynamicIncome');
    this.gold = json.asDouble('gold');
    this.goldWithdrawRatio = json.asInt('goldWithdrawRatio');
    this.id = json.asString('id');
    this.isFirstReVip = json.asBool('isFirstReVip');
    this.performance = json.asInt('performance');
    this.promoteBalanceTotal = json.asInt('promoteBalanceTotal');
    this.pwd = json.asString('pwd');
    this.rechargeTotal = json.asInt('rechargeTotal');
    this.totalIncome = json.asDouble('totalIncome');
    this.updatedAt = json.asString('updatedAt');
    this.userId = json.asInt('userId');
    this.withdrawTotal = json.asInt('withdrawTotal');
  }

  static UseAssetsModel toBean(Map<String, dynamic> json) =>
      UseAssetsModel.fromJson(json);
}
