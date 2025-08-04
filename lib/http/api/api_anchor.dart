part of 'api.dart';

extension ApiAnchor on _Api {
  ///申请主播认证
  ///[gender] 性别 1-女,2-男
  Future<bool> applyAnchor({
    required String age,
    int gender = 1,
    List<String>? images,
    required String info,
    required bool showFace,
    Tuple2<String, String>? video,
  }) async {
    try {
      Map<String, dynamic> queryMap = {
        "age": age,
        "gender": gender,
        "info": info,
        "showFace": showFace,
      };
      if (images != null && images.isNotEmpty) {
        queryMap["imgs"] = images;
      }
      if (video != null && video.item1.isNotEmpty && video.item2.isNotEmpty) {
        queryMap["video"] = {"id": video.item1, "videoUrl": video.item2};
      }

      await httpInstance.post(
        url: 'blogger/certApply',
        body: queryMap,
      );
      return true;
    } catch (e) {
      logger.e(e);
      return false;
    }
  }

  ///获取主播信息
  Future<AnchorInfoModel?> fetchAnchorInfo() async {
    try {
      final response = await httpInstance.get(
        url: 'blogger/getInfo',
        complete: AnchorInfoModel.fromJson,
      );
      return response;
    } catch (e) {
      logger.e(e);
      return null;
    }
  }

  ///开播/下播
  ///[status] true-开播,false-下播
  Future<bool> changeAnchorStatus({required bool status}) async {
    try {
      await httpInstance.post(
        url: 'blogger/onOffLine',
        body: {"onLine": status},
      );
      return true;
    } catch (e) {
      logger.e(e);
      return false;
    }
  }

  ///获取情趣类型
  Future<List<SexTypeModel>> fetchSexType() async {
    try {
      final response = await httpInstance.get(
        url: 'blogger/getInterestType',
        complete: SexTypeModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      logger.e(e);
      return [];
    }
  }

  ///开播设置
  ///[gender] 性别 1-女,2-男
  ///[payType] 付费类型 1-按分钟收费
  Future<bool> startBroadcastSet({
    required String coverImg,
    required String title,
    required bool showFace,
    required List<String> interestType,
    int gender = 1,
    required String age,
    required String job,
    int payType = 1,
    required int unitPrice,
  }) async {
    try {
      Map<String, dynamic> queryMap = {
        "age": age,
        "coverImg": coverImg,
        "gender": gender,
        "interestType": interestType,
        "job": job,
        "payType": payType,
        "showFace": showFace,
        "title": title,
        "unitPrice": unitPrice,
      };
      await httpInstance.post(
        url: 'blogger/startBroadcastSet',
        body: queryMap,
      );
      return true;
    } catch (e) {
      logger.e(e);
      return false;
    }
  }

  ///礼物墙
  Future<List<GiftWallModel>> fetchGiftWalls({
    required int userId,
    required int page,
    int pageSize = 30,
  }) async {
    try {
      final response = await httpInstance.get(
        queryMap: {
          "userId": userId,
          "page": page,
          "pageSize": pageSize,
        },
        url: 'blogger/findMyGiftWall',
        complete: GiftWallModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      logger.e(e);
      return [];
    }
  }

  ///创建粉丝团||编辑粉丝团
  Future<bool> fansGroupCreateOrEdit({
    required bool hasFansGroup,
    required groupAvatar,
    required groupName,
    int monthlyPrice = 0,
    int seasonPrice = 0,
    int annualPrice = 0,
  }) async {
    try {
      await httpInstance.post(
        url: hasFansGroup ? "bloggerFansGroup/edit" : 'bloggerFansGroup/create',
        body: {
          "groupAvatar": groupAvatar,
          "groupName": groupName,
          "monthTicketPrice": monthlyPrice,
          "seasonTicketPrice": seasonPrice,
          "yearTicketPrice": annualPrice,
        },
      );
      return true;
    } catch (e) {
      logger.e(e);
      return false;
    }
  }

  // 获取我的粉丝团成员
  Future<List<QueryFansGroupMemberResp>?> queryBloggerFansGroupMember({
    required int userId,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'bloggerFansGroup/queryFansGroupMember',
        queryMap: {
          'userId': userId,
          'page': page,
          'pageSize': pageSize,
        },
        complete: QueryFansGroupMemberResp.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  // 获取群成员信息
  Future<List<GroupMemberInfoResp>?> queryBloggerGroupMemberInfo({
    required List<int> members,
    required String groupID,
  }) async {
    try {
      if (members.isEmpty) return [];
      final resp = await httpInstance.get(
        url: 'bloggerFansGroup/queryGroupMemberInfo',
        queryMap: {
          'members': members,
          'tencentGroupId': groupID,
        },
        complete: GroupMemberInfoResp.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  ///获取通话记录
  Future<List<CallRecordModel>> fetchCallRecords({
    required int page,
    int pageSize = 20,
  }) async {
    try {
      final response = await httpInstance.get(
        url: 'blogger/findVideoCallRecord',
        queryMap: {'page': page, 'pageSize': pageSize},
        complete: CallRecordModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      logger.e(e);
      return [];
    }
  }

  ///获取通话记录
  Future<List<AnchorInfoModel>> fetchVisitorRecords({
    required int page,
    int pageSize = 20,
  }) async {
    try {
      final response = await httpInstance.get(
        url: 'blogger/findVisitorRecord',
        queryMap: {'page': page, 'pageSize': pageSize},
        complete: AnchorInfoModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      logger.e(e);
      return [];
    }
  }

  ///获取收益统计
  Future<IncomeStatModel?> fetchIncomeStatistics() async {
    try {
      final response = await httpInstance.get(
        url: 'blogger/income/stat',
        complete: IncomeStatModel.fromJson,
      );
      return response;
    } catch (e) {
      logger.e(e);
      return null;
    }
  }

  ///申请提现
  ///[type] 提现类型 1-支付宝，4-USDT
  ///[purType] 1-余额 2-金币
  Future<bool> applyWithdraw({
    required int type,
    required String account,
    required double amount,
    int purType = 2,
  }) async {
    try {
      Map<String, dynamic> queryMap = {
        "payType": type,
        "money": amount,
        "purType": purType,
      };
      if (type == 1) {
        queryMap["accountNo"] = account;
      } else {
        queryMap["usdtUrl"] = account;
      }
      await httpInstance.post(
        url: 'wd/apply',
        body: queryMap,
      );
      return true;
    } catch (e) {
      logger.e(e);
      return false;
    }
  }

  ///获取设定消息组列表
  Future<Tuple2<String, List<SetUpMessagesModel>>> fetchSetUpMessages() async {
    try {
      final response = await httpInstance.get(
        url: 'bloggerMessage/list',
        queryMap: {'page': 1, 'pageSize': 30},
        requestEntireModel: true,
      );
      final List<dynamic> rawData = response['data'];
      if (rawData.isEmpty) {
        return const Tuple2("", []);
      }
      final List<SetUpMessagesModel> data =
          rawData.map((e) => SetUpMessagesModel.fromJson(e)).toList();

      return Tuple2(response['domain'], data);
    } catch (e) {
      logger.e(e);
      return const Tuple2("", []);
    }
  }

  ///添加消息
  ///[type] 消息类型 1-文字，2-语音
  Future<bool> addSetUpMessages({
    required String title,
    required int type,
    int second = 0,
    int size = 0,
    String md5 = "",
  }) async {
    try {
      Map<String, dynamic> queryMap = {
        "title": title,
        "type": type,
      };
      if (second > 0) {
        queryMap["second"] = second;
        queryMap["size"] = size;
        queryMap["md5"] = md5;
      }
      await httpInstance.post(
        url: 'bloggerMessage/add',
        body: queryMap,
      );
      return true;
    } catch (e) {
      logger.e(e);
      return false;
    }
  }

  ///编辑消息
  ///[type] 消息类型 1-文字，2-语音
  Future<bool> editSetUpMessages({
    required String id,
    required String title,
    required int type,
    int second = 0,
    int size = 0,
    String md5 = "",
  }) async {
    try {
      Map<String, dynamic> queryMap = {
        "id": id,
        "title": title,
        "type": type,
      };
      if (second > 0) {
        queryMap["second"] = second;
        queryMap["size"] = size;
        queryMap["md5"] = md5;
      }
      await httpInstance.post(
        url: 'bloggerMessage/edit',
        body: queryMap,
      );
      return true;
    } catch (e) {
      logger.e(e);
      return false;
    }
  }

  ///获取人气主播
  ///[type] 0土豪 1-魅力排行 2-人气榜
  Future<List<AnchorHotRankModel>> fetchHotAnchors(
      {required int type, int size = 10}) async {
    final url = type == 0 ? 'blogger/findConsumeRank' : 'blogger/findGiftRank';
    try {
      Map<String, dynamic> queryMap = {"type": type};
      if (type == 0) {
        queryMap["size"] = size;
      }
      final response = await httpInstance.get(
        url: url,
        queryMap: type == 0 ? null : queryMap,
        complete: AnchorHotRankModel.fromJson,
      );
      return response ?? [];
    } catch (_) {
      return [];
    }
  }

  // 好友信息
  Future<BloggerFriendsInfoModel?> getBloggerFriendsInfo(int toUserId,
      {int retry = 1, CancelToken? cancelToken}) async {
    for (int i = 0; i < retry; i++) {
      try {
        final resp = await httpInstance.get(
          url: 'blogger/friends/Info',
          queryMap: {'toUserId': toUserId},
          complete: BloggerFriendsInfoModel.fromJson,
          token: cancelToken,
        );
        return resp;
      } catch (e) {
        if (e is DioException && CancelToken.isCancel(e)) {
          return null;
        }
        // ignore
        if (i < retry - 1) {
          await Future.delayed(const Duration(seconds: 1));
        }
      }
    }
    return null;
  }

  ///获取主播列表
  Future<List<AnchorInfoModel>?> fetchAnchorsBySexType({
    required String? interestType,
    required int page,
    required int pageSize,
  }) async {
    try {
      final response = await httpInstance.get(
        url: 'blogger/findByInterestType',
        queryMap: {
          "interestType": interestType,
          "page": page,
          "pageSize": pageSize,
        },
        complete: AnchorInfoModel.fromJson,
      );
      return response;
    } catch (e) {
      return null;
    }
  }

  ///获取主播列表
  Future<List<AnchorInfoModel>?> fetchAllHostByType({
    ///("0-全部 1-在线")
    required int loadType,
    required int page,
    required int pageSize,
  }) async {
    try {
      final response = await httpInstance.get(
        url: 'blogger/bloggerList',
        queryMap: {
          "loadType": loadType,
          "page": page,
          "pageSize": pageSize,
        },
        complete: AnchorInfoModel.fromJson,
      );
      return response;
    } catch (e) {
      return null;
    }
  }

  // 添加/删除好友
  Future<bool> toggleBloggerFriends(int toUserId,
      {required bool? friend}) async {
    try {
      await httpInstance.post(
        url: 'blogger/addFriends',
        body: {'action': friend == true ? false : true, 'toUserId': toUserId},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  // 获取通话对方信息-拨打方
  Future<CallRelationInfoResp?> getBloggerCallRelationInfoAsDialer(
          int toUserId) =>
      _getBloggerCallRelationInfo(toUserId: toUserId);

  // 获取通话对方信息-接听方
  Future<CallRelationInfoResp?> getBloggerCallRelationInfoAsReceiver(
    int fromUserId, {
    CancelToken? cancelToken,
    required int retry,
  }) =>
      _getBloggerCallRelationInfo(
        fromUserId: fromUserId,
        cancelToken: cancelToken,
        retry: retry,
      );

  // 获取通话对方信息, 参数2选1
  Future<CallRelationInfoResp?> _getBloggerCallRelationInfo({
    int? toUserId,
    int? fromUserId,
    CancelToken? cancelToken,
    int retry = 1,
  }) async {
    for (int i = 0; i < retry; i++) {
      try {
        final resp = await httpInstance.get(
          url: 'blogger/call/relationInfo',
          queryMap: {
            'toId': toUserId,
            'fromId': fromUserId,
          },
          token: cancelToken,
          complete: CallRelationInfoResp.fromJson,
        );
        return resp;
      } catch (e) {
        if (e is DioException && CancelToken.isCancel(e)) {
          return null;
        }
        if (i != retry - 1) {
          await Future.delayed(const Duration(milliseconds: 500));
        }
      }
    }
    return null;
  }

  // 通话每分钟上报
  Future<BloggerOnCallReportResp?> reportBloggerOnCall(
      {required String callId}) async {
    try {
      final resp = await httpInstance.post(
        url: 'blogger/onCall/report',
        body: {'callId': callId},
        complete: BloggerOnCallReportResp.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  // 通话结束上报
  Future<bool> reportBloggerCallEnd({
    required int callDuration,
    required String callId,
  }) async {
    try {
      await httpInstance.post(
        url: 'blogger/videoCall/endReport',
        body: {'callId': callId, 'callDuration': callDuration},
      );
      return true;
    } catch (e) {
      return false;
    }
  }
}
