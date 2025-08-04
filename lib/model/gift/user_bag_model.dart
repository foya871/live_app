import 'package:json2dart_safe/json2dart.dart';

import '../../utils/enum.dart';

class UserBagModel {
  final double charmValue;
  final int costType;
  final String createdAt;
  final String giftId;
  final String giftImg;
  final String giftName;
  final double giftPrice;
  final String id;
  final String updatedAt;
  final int userId;

  UserBagModel.fromJson(Map<String, dynamic> json)
      : charmValue = json.asDouble('charmValue'),
        costType = json.asInt('costType', GiftCostTypeEnum.none),
        createdAt = json.asString('createdAt'),
        giftId = json.asString('giftId'),
        giftImg = json.asString('giftImg'),
        giftName = json.asString('giftName'),
        giftPrice = json.asDouble('giftPrice'),
        id = json.asString('id'),
        updatedAt = json.asString('updatedAt'),
        userId = json.asInt('userId');
}
