import 'package:get/get.dart';
import 'package:json2dart_safe/json2dart.dart';

import '../../utils/enum.dart';

class ChatUserSignResp {
  final int sdkAppID;
  final String userSig;
  final String licenseUrl;
  final String licenseKey;
  ChatUserSignResp.fromJson(Map<String, dynamic> json)
      : sdkAppID = json.asInt('sdkAppID'),
        userSig = json.asString('userSig'),
        licenseUrl = json.asString('licenseUrl'),
        licenseKey = json.asString('licenseKey');
}

class ReceiveRedEnvelopInfoModel {
  final String avatar;
  final double gold;
  final bool isLucky;
  final String nickName;
  final int userId;
  final String createdAt;

  ReceiveRedEnvelopInfoModel.fromJson(Map<String, dynamic> json)
      : avatar = json.asString('avatar'),
        gold = json.asDouble('gold'),
        isLucky = json.asBool('isLucky'),
        nickName = json.asString('nickName'),
        userId = json.asInt('userId'),
        createdAt = json.asString('createdAt');

  static dynamic toBean(dynamic json) =>
      ReceiveRedEnvelopInfoModel.fromJson(json);
}

class RedEnvelopeModel {
  final String avatar; // 发送者头像
  final String createdAt; // 发送时间
  final double gold; // 金币
  final String id; // 红包id
  final String nickName; // 发送者name
  final ChatRedEnvelopeGroupRecvType receiveType; // 红包可领取对象 1所有成员 2-只有群主可领取
  final int receiveUserId; // 指定的用户ID才能收
  final List<ReceiveRedEnvelopInfoModel> receiveUserInfos;
  final double receivedGold; // 已被领取的金额
  final int redEnvelopeNum; // (群红包)可以领的数量
  final ChatRedEnvelopeType redType; //红包类型 1-个人红包。2-群成员红包
  final String showText; // 聊骚语
  final String tencentGroupId;
  final String updatedAt;
  final int userId; // 发送者id

  int get receivedNum => receiveUserInfos.length;

  ReceiveRedEnvelopInfoModel? getUserInfo(int userId) =>
      receiveUserInfos.firstWhereOrNull((e) => e.userId == userId);

  RedEnvelopeModel.fromJson(Map<String, dynamic> json)
      : avatar = json.asString('avatar'),
        createdAt = json.asString('createdAt'),
        gold = json.asDouble('gold'),
        id = json.asString('id'),
        nickName = json.asString('nickName'),
        receiveType = json.asInt('receiveType'),
        receiveUserId = json.asInt('receiveUserId'),
        receiveUserInfos = json.asList<ReceiveRedEnvelopInfoModel>(
                'receiveUserInfos', ReceiveRedEnvelopInfoModel.toBean) ??
            [],
        receivedGold = json.asDouble('receivedGold'),
        redEnvelopeNum = json.asInt('redEnvelopeNum'),
        redType = json.asInt('redType'),
        showText = json.asString('showText'),
        tencentGroupId = json.asString('tencentGroupId'),
        updatedAt = json.asString('updatedAt'),
        userId = json.asInt('userId');
}

// 红包详情
class RedEnvelopeInfoResp extends RedEnvelopeModel {
  final int status; //状态1-专属红包，没资格领取，2-你已领取过，3-已被领取完，4-可领取
  final int remainNum; // 剩余可领取个数
  bool get canRecv => status == 4;
  RedEnvelopeInfoResp.fromJson(super.json)
      : remainNum = json.asInt('remainNum'),
        status = json.asInt('status'),
        super.fromJson();
}

// 私信次数
class QueryPrivateChatNumResp {
  final int privateChatDailyNum;
  final int privateChatNum;

  QueryPrivateChatNumResp.fromJson(Map<String, dynamic> json)
      : privateChatDailyNum = json.asInt('privateChatDailyNum'),
        privateChatNum = json.asInt('privateChatNum');
}
