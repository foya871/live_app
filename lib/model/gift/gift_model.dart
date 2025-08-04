import 'package:json2dart_safe/json2dart.dart';

import '../../tencent_cloud/message_custom/message_custom_gift.dart';
import '../../utils/enum.dart';

class GiftModel {
  final double charmValue;
  final int costType;
  final String createdAt;
  final String giftImg;
  final String giftName;
  final String id;
  final double price;
  final String updatedAt;

  MessageCustomGift toMessage() => MessageCustomGift(
        giftId: id,
        giftName: giftName,
        giftPrice: price,
        giftImg: giftImg,
        charmValue: charmValue,
      );

  GiftModel.fromJson(Map<String, dynamic> json)
      : charmValue = json.asDouble('charmValue'),
        costType = json.asInt('costType', GiftCostTypeEnum.none),
        createdAt = json.asString('createdAt'),
        giftImg = json.asString('giftImg'),
        giftName = json.asString('giftName'),
        id = json.asString('id'),
        price = json.asDouble('price'),
        updatedAt = json.asString('updatedAt');
}
