import 'package:json2dart_safe/json2dart.dart';
import 'package:live_app/tencent_cloud/message_custom/message_custom_business_id.dart';
import 'package:tencent_cloud_chat_plus/tencent_cloud_chat_plus.dart';

import '../../../model/chat/chat_models.dart';

class MessageCustomSendRedEnvelope extends TencentCloudChatPlusMessageCustom {
  final String reId;
  final double gold;
  final String showText;
  final int senderId;
  final String senderName;
  final String senderAvatar;
  final int redType;
  final int receiveType;
  final int receiveUserId;
  final int redEnvelopeNum;
  final String createdAt;

  @override
  String getSummary() => '[红包] $showText';

  @override
  String? getPushDesc() => getSummary();

  MessageCustomSendRedEnvelope.fromModel(RedEnvelopeModel model)
      : reId = model.id,
        gold = model.gold,
        showText = model.showText,
        senderId = model.userId,
        senderName = model.nickName,
        senderAvatar = model.avatar,
        redType = model.redType,
        receiveType = model.receiveType,
        receiveUserId = model.receiveUserId,
        redEnvelopeNum = model.redEnvelopeNum,
        createdAt = model.createdAt,
        super(businessId: MessageCustomBusinessId.sendRedEnvelope);

  MessageCustomSendRedEnvelope.fromJson(super.json)
      : reId = json.asString('reId'),
        gold = json.asDouble('gold'),
        showText = json.asString('showText'),
        senderId = json.asInt('senderId'),
        senderName = json.asString('senderName'),
        senderAvatar = json.asString('senderAvatar'),
        redType = json.asInt('redType'),
        receiveType = json.asInt('receiveType'),
        receiveUserId = json.asInt('receiveUserId'),
        redEnvelopeNum = json.asInt('redEnvelopeNum'),
        createdAt = json.asString('createdAt'),
        super.fromJson();

  @override
  Map<String, dynamic> toJson() => {
        ...super.toJson(),
        'reId': reId,
        'gold': gold,
        'showText': showText,
        'senderId': senderId,
        'senderName': senderName,
        'senderAvatra': senderAvatar,
        'receiveType': receiveType,
        'receiveUserId': receiveUserId,
        'redEnvelopeNum': redEnvelopeNum,
        'createdAt': createdAt,
      };
}
