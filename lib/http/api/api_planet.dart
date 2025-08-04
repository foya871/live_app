part of 'api.dart';

extension ApiPlanet on _Api {
  Future<List<InterestTypeModel>?> getInterestType() async {
    try {
      final resp = await httpInstance.get<InterestTypeModel>(
        url: 'blogger/getInterestType',
        complete: InterestTypeModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<RandomBloggerResponse?> randomBlogger(
      {List<String>? interestType, bool? showFace}) async {
    var params = <String, dynamic>{};
    if (notEmpty(interestType)) {
      params['interestType'] = interestType;
    }
    if (notEmpty(showFace)) {
      params['showFace'] = showFace;
    }
    try {
      final resp = await httpInstance.get<RandomBloggerResponse>(
        url: 'blogger/randomBlogger',
        queryMap: params,
      );
      return RandomBloggerResponse.fromJson(resp);
    } catch (e) {
      return null;
    }
  }

  ///匹配主播
  Future<RandoBloggerModel?> matchBlogger(
      {List<String>? interestType, bool? showFace}) async {
    var params = <String, dynamic>{};
    if (notEmpty(interestType)) {
      params['interestType'] = interestType;
    }
    if (notEmpty(showFace)) {
      params['showFace'] = showFace;
    }
    try {
      final resp = await httpInstance.get<RandoBloggerModel>(
        url: 'blogger/matchBlogger',
        queryMap: params,
        complete: RandoBloggerModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  Future<List<EmojiModel>?> getEmojiList(int page, int pageSize) async {
    try {
      final resp = await httpInstance.get<EmojiModel>(
        url: 'emoji/list',
        queryMap: {'page': page, 'pageSize': pageSize},
        complete: EmojiModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  ///表情包观看记录
  Future<List<EmojiModel>?> fetchEmojiHistoryList(
      {required int page, required int pageSize}) async {
    try {
      final resp = await httpInstance.get<EmojiModel>(
        url: 'emoji/getBrowseRecord',
        queryMap: {'page': page, 'pageSize': pageSize},
        complete: EmojiModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  ///[classifyType] 类型 1-动态，2-树洞，3-把妹三千
  ///[sortType] 加载类型： 1-精选(最热) 2-最新
  Future<List<DynamicModel>?> getCommunityDynamicList(
      int classifyType, int sortType, int page, int pageSize) async {
    try {
      final resp = await httpInstance.get<DynamicModel>(
        url: 'community/dynamic/list',
        queryMap: {
          'classifyType': classifyType,
          'sortType': sortType,
          'page': page,
          'pageSize': pageSize
        },
        complete: DynamicModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  ///动态详情
  Future<DynamicModel?> getDynamicDetail(int dynamicId) async {
    try {
      final resp = await httpInstance.get<DynamicModel>(
        url: 'community/dynamic/dynamicInfo',
        queryMap: {'dynamicId': dynamicId},
        complete: DynamicModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  Future<EmojiModel?> getEmojiInfo(String id) async {
    try {
      final resp = await httpInstance.get<EmojiModel>(
        url: 'emoji/emojiInfo',
        queryMap: {'id': id},
        complete: EmojiModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  Future<bool> buyEmoji(String id) async {
    try {
      await httpInstance.post<EmojiModel>(
        url: 'emoji/pur',
        body: {'emojiId': id},
        complete: EmojiModel.fromJson,
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<dynamic> downloadImage(String url, String savePath) async {
    try {
      final response = await httpInstance.downloadUni8(url, savePath);
      return response.data;
    } catch (e) {
      return null;
    }
  }

  ///首页活动
  ///[announcementType] 公告类型 1:首页图片文字公告 2:消息文字公告 3:群聊文字公告
  Future<AnnouncementImageModel?> getAnnouncementList(
      int announcementType) async {
    try {
      final resp = await httpInstance.get<AnnouncementImageModel>(
        url: 'announcement/list',
        queryMap: {"announcementType": announcementType},
        complete: AnnouncementImageModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  ///每日推荐
  Future<List<DailyRecommendModel>?> getDailyRecommendList(
      int page, int pageSize) async {
    try {
      final resp = await httpInstance.get<DailyRecommendModel>(
        url: 'community/dynamic/dailyRecommendList',
        queryMap: {'page': page, 'pageSize': pageSize},
        complete: DailyRecommendModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<UserInfo?> getUserInfo(int userId) async {
    try {
      final resp = await httpInstance.post<UserInfo>(
        url: 'user/base/info',
        body: {"userId": userId},
        complete: UserInfo.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  ///获取个人动态
  ///[classifyType] 类型 1-动态，2-树洞
  ///[featuredOrFans] 是否粉丝专属
  ///[status] 1-审核中，2-审核通过，3-审核拒绝
  Future<List<DynamicModel>?> getDynamicPersonList(int page, int pageSize,
      int userId, int classifyType, bool featuredOrFans, int status) async {
    try {
      final resp = await httpInstance.get<DynamicModel>(
        url: 'community/dynamic/person/list',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'userId': userId,
          'classifyType': classifyType,
          'featuredOrFans': featuredOrFans,
          'status': status
        },
        complete: DynamicModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<CommentDynamicModel>?> getDynamicCommentList(
      int page, int pageSize, int dynamicId,
      {String? parentId}) async {
    try {
      var params = <String, dynamic>{
        'page': page,
        'pageSize': pageSize,
        'dynamicId': dynamicId
      };
      if (notEmpty(parentId)) {
        params["parentId"] = parentId!;
      }
      final resp = await httpInstance.get<CommentDynamicModel>(
        url: 'community/dynamic/commentList',
        queryMap: params,
        complete: CommentDynamicModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  ///搜索
  Future<SearchResModel?> getSearch({
    required String searchWord,
    required int searchType,
    required int classifyType,
    required int page,
    int pageSize = 20,
  }) async {
    try {
      final response = await httpInstance.get(
        url: 'search/keyWord',
        queryMap: {
          'searchWord': searchWord,
          'searchType': searchType,
          if (classifyType != 0) 'classifyType': classifyType,
          'page': page,
          'pageSize': pageSize,
        },
        complete: SearchResModel.fromJson,
      );
      return response;
    } catch (e) {
      return null;
    }
  }

  ///社区发送评论
  Future<bool> communitySaveComment(int dynamicId, String content,
      {int? parentId, String? topId, String? img}) async {
    try {
      var params = <String, dynamic>{
        'dynamicId': dynamicId,
        'content': content
      };
      if (notEmpty(parentId)) {
        params["parentId"] = parentId!;
      }
      if (notEmpty(topId)) {
        params["topId"] = topId!;
      }
      if (notEmpty(img)) {
        params["img"] = img!;
      }
      await httpInstance.post(
        url: 'community/dynamic/saveComment',
        body: params,
      );
      return true;
    } catch (e) {
      logger.e(e);
      return false;
    }
  }

  ///关联动态列表
  Future<List<DynamicSourceModel>?> getDynamicSourceList(int dynamicId) async {
    try {
      final resp = await httpInstance.get<DynamicSourceModel>(
        url: 'community/dynamic/dynamicSourceList',
        queryMap: {'dynamicId': dynamicId},
        complete: DynamicSourceModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }
}
