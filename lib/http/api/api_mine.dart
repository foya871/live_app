part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiMine on _Api {
  //获取分享链接
  Future<ShareRespModel?> getShareLink() async {
    try {
      final resp = await httpInstance.get<ShareRespModel>(
        url: 'user/shared/link',
        complete: ShareRespModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  ///我邀请的人
  Future<InviteRecordModel?> fecthSpreadUserList({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<InviteRecordModel>(
        url: 'user/getUserProcess',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: InviteRecordModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  ///推广收益明细
  Future<InviteProfitModel?> fecthPromoteIncome({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<InviteProfitModel>(
        url: 'user/getPromoteIncome',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: InviteProfitModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  //在线客服
  Future<ServiceModel?> getOnlineService() async {
    try {
      final resp = await httpInstance.get<ServiceModel>(
        url: 'news/customer/sign',
        complete: ServiceModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  ///修改用户信息
  Future<bool> updateUserInfo(Map<String, dynamic> parameter) async {
    try {
      await httpInstance.post(
        url: 'user/modify/info',
        body: parameter,
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  /**类型 1-动态，2-树洞，3-把妹三千，4-每日推荐 */

  ///观看记录
  Future<List<T>?> fetchWatchHistoryList<T>({
    required int page,
    required int pageSize,
    required int classifyType,
    JSON2ModelComplete<T>? complete,
  }) async {
    try {
      final resp = await httpInstance.get<T>(
        url: 'community/dynamic/getBrowseRecord',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          "classifyType": classifyType,
        },
        complete: complete,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<VideoBaseModel>?> getRecordVideoList({
    required int page,
    required int pageSize,
    required int videoMark,
  }) async {
    try {
      final resp = await httpInstance.get<VideoBaseModel>(
        url: 'video/getBrowseRecord',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'videoMark': videoMark,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  ///商品浏览记录
  Future<List<ProductModel>?> getRecordProductList({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<ProductModel>(
        url: 'product/getBrowseRecord',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: ProductModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  ///该接口可用于用户的点赞列表
  /****类型 1-动态，2-树洞，3-把妹三千，4-每日推荐 */
  Future<List<T>> fetchMyLikeList<T>({
    int classifyType = 1,
    required int page,
    required int pageSize,
    JSON2ModelComplete<T>? complete,
  }) async {
    try {
      final resp = await httpInstance.get<T>(
        url: 'community/dynamic/userLike',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'classifyType': classifyType,
        },
        complete: complete,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  Future<List<VideoBaseModel>> fetchMyVideoLikeList<T>({
    required int page,
    required int pageSize,
    required int userId,
    JSON2ModelComplete<T>? complete,
  }) async {
    try {
      final resp = await httpInstance.get<VideoBaseModel>(
        url: 'video/userLikes',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'userId': userId,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  ///写真浏览记录
  Future<List<DynamicModel>?> getRecordPortrayListByMine({
    int classifyType = 1,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<DynamicModel>(
        url: 'community/dynamic/user/purList',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'classifyType': classifyType,
          'isRanking': false,
        },
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  ///粉丝团购买记录
  Future<List<FansGroupModel>?> getRecordFansGroupByMine({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<FansGroupModel>(
        url: 'bloggerFansGroup/user/purList',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: FansGroupModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  ///该接口可用于用户的帖子购买记录列表和购买排行榜
  ///因返回类型或许不一致
  ///调用时自行使用 xxxModel.fromJson
  Future<List<T>> getRecordPortrayList<T>({
    int classifyType = 1,
    required int page,
    required int pageSize,
    required bool isRanking,
    required T Function(Map<String, dynamic>)? complete,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'community/dynamic/user/purList',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'classifyType': classifyType,
          'isRanking': isRanking,
        },
        complete: complete,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  ///游戏浏览记录
  Future<List<DynamicModel>?> getRecordGameList({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<DynamicModel>(
        url: 'adultgame/getBrowseRecord',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: DynamicModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  // 获取分类详情
  Future<List<ConnotationModel>?> getFictionBuyList(
      {int? connotationId, int? page = 0, int? pageSize = 30}) async {
    Map<String, dynamic>? body = {};
    body["page"] = page;
    body["pageSize"] = pageSize;
    body["connotationId"] = connotationId;
    try {
      final resp = await httpInstance.get(
        url: 'community/dynamic/user/purList',
        queryMap: body,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  ///内涵图浏览记录
  Future<List<ConnotationModel>?> getRecordConnotationList({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<ConnotationModel>(
        url: 'connotation/getBrowseRecord',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: ConnotationModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  ///小说浏览记录
  Future<List<FictionBase>?> getRecordFictionList({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<FictionBase>(
        url: 'fiction/base/getBrowseRecord',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: FictionBase.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  ///会员卡和金币列表
  ///[isRecommend] 是否推荐
  Future<VipGoldTypeModel?> getVipGoldCards({bool isRecommend = false}) async {
    try {
      final response = await httpInstance.get(
        url: 'user/vip/card/list',
        queryMap: isRecommend ? {'recommend': isRecommend} : null,
        complete: VipGoldTypeModel.fromJson,
      );
      return response;
    } catch (e) {
      return null;
    }
  }

  Future<Map<String, dynamic>?> getPersonComicsList({
    required int page,
    required int pageSize,
    String searchWord = '',
  }) async {
    try {
      final resp = await httpInstance.get<RecordModel>(
        url: 'comics/like/list',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'searchWord': searchWord,
        },
        complete: null,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  ///获取用户流水记录
  ///[mark] 不传即全部 1-收入，2-支出
  Future<List<RecordModel>> geUserflowRecordList({
    required int page,
    int pageSize = 20,
    int mark = 0,
  }) async {
    try {
      Map<String, dynamic> queryMap = {
        'page': page,
        'pageSize': pageSize,
      };
      if (mark != 0) {
        queryMap['mark'] = mark;
      }

      final response = await httpInstance.get(
        url: 'tran/view/list',
        queryMap: queryMap,
        complete: RecordModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  ///获取用户提现记录
  Future<List<WithdrawRecordModel>> geUserWithDrawRecordList({
    required int page,
    int pageSize = 20,
  }) async {
    try {
      final response = await httpInstance.get(
        url: 'wd/record',
        queryMap: {'page': page, 'pageSize': pageSize},
        complete: WithdrawRecordModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  ///兑换码
  Future<bool> exchangeCode(String reCode) async {
    try {
      await httpInstance.post(
        url: 'user/redeem/vip',
        body: {'reCode': reCode},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  ///签到
  Future<CheckInInfoModel?> getCheckInInfo() async {
    try {
      final response = await httpInstance.get(
        url: 'checkin/list',
        complete: CheckInInfoModel.fromJson,
      );
      return response;
    } catch (e) {
      logger.e(e);
      return null;
    }
  }

  ///查询福利任务信息
  Future<List<CheckInDailyBenefitsModel>> getDailyBenefits() async {
    try {
      final response = await httpInstance.get(
        url: 'dailyFitUser/fitUserInfo',
        complete: CheckInDailyBenefitsModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  ///领取福利奖励
  Future<bool> getDailyBenefitsPrizes(String missionId) async {
    try {
      await httpInstance.post(
        url: 'dailyFitUser/claimRewards',
        body: {'id': missionId},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  ///获取签到奖励明细
  Future<List<RewardDetailsModel>> getRewardDetails(
      {required int page, int pageSize = 20}) async {
    try {
      final response = await httpInstance.get(
        url: 'checkin/rewardInfo',
        queryMap: {'page': page, 'pageSize': pageSize},
        complete: RewardDetailsModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  ///加群开车
  Future<List<OfficialGroupModel>> getOfficialGroup({int type = 2}) async {
    try {
      final response = await httpInstance.get(
        url: 'sys/group/list',
        complete: OfficialGroupModel.fromJson,
        queryMap: {
          'type': type,
        },
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  ///永久网址
  Future<List<PermanentAddressModel>> getPermanentAddress() async {
    try {
      final response = await httpInstance.get(
        url: 'sys/getPermanentAddress',
        complete: PermanentAddressModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      logger.e(e);
      return [];
    }
  }

  /// 签到
  Future<bool> checkInStart() async {
    try {
      await httpInstance.get(url: 'checkin/clickToCheckin');
      return true;
    } catch (e) {
      return false;
    }
  }

  ///积分领取
  Future<bool> getIntegralPrizes(int missionId) async {
    try {
      await httpInstance.post(url: 'checkIn/receiveIntegral', body: {
        'id': missionId,
      });
      return true;
    } catch (e) {
      return false;
    }
  }

  ///积分兑换
  Future<bool> exchangeIntegralPrizes(int prizeId) async {
    try {
      await httpInstance.post(url: 'checkIn/exchange', body: {
        'prizeId': prizeId,
      });
      return true;
    } catch (e) {
      return false;
    }
  }

  ///获取收货地址
  Future<List<ShippingAddressModel>> getShippingAddressList(
      {required int userId, int defaultStatus = 0}) async {
    try {
      Map<String, dynamic> queryMap = {
        'userId': userId,
      };
      if (defaultStatus != 0) {
        queryMap['defaultStatus'] = defaultStatus;
      }
      final response = await httpInstance.get(
        url: 'addressConfig/list',
        queryMap: queryMap,
        complete: ShippingAddressModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  ///添加收货地址 编辑收货地址
  ///[isEdit] 是否编辑
  Future<bool> operateShippingAddress({
    required Map<String, dynamic> parameter,
    bool isAdd = true,
  }) async {
    try {
      if (isAdd) {
        await httpInstance.post(
          url: 'addressConfig/addressConfig/add',
          body: parameter,
        );
      } else {
        await httpInstance.post(
          url: 'addressConfig/addressConfig/edit',
          body: parameter,
        );
      }
      return true;
    } catch (e) {
      return false;
    }
  }

  ///获取粉丝团
  Future<List<TicketModel>?> getTicketList(int userId) async {
    try {
      final response = await httpInstance.get(
        url: 'bloggerFansGroup/getTicketList',
        queryMap: {
          'userId': userId,
        },
        complete: TicketModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return null;
    }
  }

  ///加入粉丝团
  Future<bool> fansGroupJoin(int userId, int ticketType) async {
    try {
      var params = <String, dynamic>{
        'userId': userId,
        'ticketType': ticketType
      };
      await httpInstance.post(
        url: 'bloggerFansGroup/join',
        body: params,
      );
      return true;
    } catch (e) {
      logger.e(e);
      return false;
    }
  }

  ///设置免打扰
  Future<bool> setDisturb({required bool open}) async {
    try {
      await httpInstance.post(url: 'user/setDisturb', body: {'open': open});
      return true;
    } catch (e) {
      return false;
    }
  }
}
