part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiChat on _Api {
  // 获取签名
  Future<ChatUserSignResp?> fetchChatUserSign() async {
    try {
      final resp = await httpInstance.get(
        url: 'chat/userSign',
        complete: ChatUserSignResp.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  // 发送红包
  Future<RedEnvelopeModel?> sendChatRedEnvelope({
    required double gold,
    required String? groupID,
    required int redEnvelopeNum,
    int? receiveUserId,
    String? showText,
  }) async {
    try {
      int? receiveType; //红包可领取对象 1所有成员 2-只有群主可领取
      var redType = ChatRedEnvelopeTypeEnum.user;
      if (groupID != null && groupID.isNotEmpty) {
        redType = ChatRedEnvelopeTypeEnum.group;
        receiveType = receiveUserId == null ? 1 : 2;
      }
      final resp = await httpInstance.post(
        url: 'chat/send/redEnvelop',
        body: {
          'gold': gold,
          'receiveType': receiveType,
          'receiveUserId': receiveUserId,
          'redEnvelopeNum': redEnvelopeNum,
          'redType': redType,
          'showText': showText,
        },
        complete: RedEnvelopeModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  // 领取红包
  Future<RedEnvelopeModel?> recvChatRedEnvelope(String id) async {
    try {
      final resp = await httpInstance.post(
        url: 'chat/receive/redEnvelop',
        body: {'id': id},
        complete: RedEnvelopeModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  // 红包记录
  Future<List<RedEnvelopeModel>?> getChatRedEnvelopeRecords(
      {String? lastId, required int type}) async {
    try {
      final resp = await httpInstance.post(
        url: 'chat/redEnvelop/record',
        body: {
          'id': lastId,
          'type': type,
        },
        complete: RedEnvelopeModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  // 获取红包状态
  Future<RedEnvelopeInfoResp?> getChatRedEnvelopeDetail(String id) async {
    try {
      final resp = await httpInstance.get(
        url: 'chat/find/redEnvelopInfo',
        queryMap: {'id': id},
        complete: RedEnvelopeInfoResp.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  // 获取私信次数
  Future<QueryPrivateChatNumResp?> getChatPrivateChatNum() async {
    try {
      final resp = await httpInstance.get(
        url: 'chat/find/privateChatNum',
        complete: QueryPrivateChatNumResp.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }
}
