import 'package:json2dart_safe/json2dart.dart';
import 'package:live_app/generate/app_image_path.dart';

import 'recharge_type_model.dart';

class VipModel {
  int? cardId;
  String? cardName;
  String? cardImg;
  int? vipNumber;
  double? disPrice;
  double? price;
  String? desc;
  double? giveDiamond;
  int? cardType;

  ///会员卡类型 (0-普通用户; 1-体验卡; 2-周卡; 4-月卡; 6-季卡; 9-年卡)
  bool? isDeduct;
  bool? isNewUserDeduct;
  String? startDate;
  int? expiredDate;
  int? expiredTime;

  ///过期倒计时
  bool? isActivity;
  String? activityImg;
  List<RechargeTypeModel>? types;
  List<RightsDesc>? rightsDesc;
  bool? chatCard;

  VipModel.empty() : this.fromJson({});

  bool get isEmpty => cardId == null || cardId == 0;

  VipModel({
    this.cardId,
    this.cardName,
    this.cardImg,
    this.vipNumber,
    this.disPrice,
    this.price,
    this.desc,
    this.giveDiamond,
    this.cardType,
    this.isDeduct,
    this.isNewUserDeduct,
    this.startDate,
    this.expiredDate,
    this.expiredTime,
    this.isActivity,
    this.activityImg,
    this.types,
    this.rightsDesc,
    this.chatCard,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('cardId', cardId)
      ..put('cardName', cardName)
      ..put('cardImg', cardImg)
      ..put('vipNumber', vipNumber)
      ..put('disPrice', disPrice)
      ..put('price', price)
      ..put('desc', desc)
      ..put('giveDiamond', giveDiamond)
      ..put('cardType', cardType)
      ..put('isDeduct', isDeduct)
      ..put('isNewUserDeduct', isNewUserDeduct)
      ..put('startDate', startDate)
      ..put('expiredDate', expiredDate)
      ..put('expiredTime', expiredTime)
      ..put('isActivity', isActivity)
      ..put('activityImg', activityImg)
      ..put('rightsDesc', rightsDesc?.map((v) => v.toJson()).toList())
      ..put('types', types?.map((v) => v.toJson()).toList())
      ..put('chatCard', chatCard);
  }

  VipModel.fromJson(Map<String, dynamic> json) {
    cardId = json.asInt('cardId');
    cardName = json.asString('cardName');
    cardImg = json.asString('cardImg');
    vipNumber = json.asInt('vipNumber');
    disPrice = json.asDouble('disPrice');
    price = json.asDouble('price');
    desc = json.asString('desc');
    giveDiamond = json.asDouble('giveDiamond');
    cardType = json.asInt('cardType');
    isDeduct = json.asBool('isDeduct');
    isNewUserDeduct = json.asBool('isNewUserDeduct');
    startDate = json.asString('startDate');
    expiredDate = json.asInt('expiredDate');
    expiredTime = json.asInt('expiredTime');
    isActivity = json.asBool('isActivity');
    activityImg = json.asString('activityImg');
    types = json.asList<RechargeTypeModel>('types',
        (v) => RechargeTypeModel.fromJson(Map<String, dynamic>.from(v)));
    rightsDesc = json.asList<RightsDesc>(
        'rightsDesc', (v) => RightsDesc.fromJson(Map<String, dynamic>.from(v)));
    chatCard = json.asBool('chatCard');
  }

  static dynamic toBean(dynamic json) => VipModel.fromJson(json);
}

class RightsDesc {
  String? desc;
  String? title;

  RightsDesc({
    this.desc,
    this.title,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('desc', this.desc)
      ..put('title', this.title);
  }

  RightsDesc.fromJson(Map<String, dynamic> json) {
    this.desc = json.asString('desc');
    this.title = json.asString('title');
  }
}
