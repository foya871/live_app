import 'package:json2dart_safe/json2dart.dart';
import 'package:live_app/tencent_cloud/message_custom/message_custom_business_id.dart';
import 'package:tencent_cloud_chat_plus/tencent_cloud_chat_plus.dart';

class MessageCustomGift extends TencentCloudChatPlusMessageCustom {
  final String giftId;
  final String giftName;
  final double giftPrice;
  final String giftImg;
  final double charmValue;

  MessageCustomGift({
    required this.giftId,
    required this.giftName,
    required this.giftPrice,
    required this.giftImg,
    required this.charmValue,
  }) : super(businessId: MessageCustomBusinessId.giveGift);

  @override
  String getSummary() => '[礼物] $giftName';
  @override
  String getPushDesc() => getSummary();

  MessageCustomGift.fromJson(super.json)
      : giftId = json.asString('giftId'),
        giftName = json.asString('giftName'),
        giftPrice = json.asDouble('giftPrice'),
        giftImg = json.asString('giftImg'),
        charmValue = json.asDouble('charmValue'),
        super.fromJson();

  @override
  Map<String, dynamic> toJson() => {
        ...super.toJson(),
        'giftId': giftId,
        'giftName': giftName,
        'giftPrice': giftPrice,
        'giftImg': giftImg,
        'charmValue': charmValue,
      };
}
