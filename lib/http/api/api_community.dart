part of 'api.dart';

extension ApiCommunity on _Api {
  // 获取分类详情
  Future<IntensionMapDetailModel?> getIntensionMapDetailFindList(
      {int? connotationId, int? page = 0, int? pageSize = 30}) async {
    Map<String, dynamic>? body = {};
    body["page"] = page;
    body["pageSize"] = pageSize;
    body["connotationId"] = connotationId;
    try {
      final resp = await httpInstance.get(
        url: 'connotation/detail',
        queryMap: body,
      );
      return IntensionMapDetailModel.fromJson(resp);
    } catch (e) {
      return null;
    }
  }

  // 获取分类(包含固定和已选的)
  Future<List<IntensionMapBaseFindModel>?> getIntensionMapFindList(
      Map<String, dynamic>? body1,
      {int? page = 0,
      int? pageSize = 30}) async {
    Map<String, dynamic>? body = body1 ?? {};
    body["page"] = page;
    body["pageSize"] = pageSize;
    try {
      final resp = await httpInstance.get<IntensionMapBaseFindModel>(
        url: 'connotation/list',
        queryMap: body,
        complete: IntensionMapBaseFindModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  // 获取分类(包含固定和已选的)
  Future<List<AttionFriendBean>?> getAttentionList(Map<String, dynamic>? body1,
      {int? page = 0, int? pageSize = 30}) async {
    Map<String, dynamic>? body = body1 ?? {};
    body["page"] = page;
    body["pageSize"] = pageSize;
    try {
      final resp = await httpInstance.get<AttionFriendBean>(
        url: 'user/attentionList',
        queryMap: body,
        complete: AttionFriendBean.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  // 获取分类(包含固定和已选的)
  Future<List<AttionFriendBean>?> getUserFriends(
      {int? page = 0, int? pageSize = 30}) async {
    Map<String, dynamic>? body = {};
    body["page"] = page;
    body["pageSize"] = pageSize;
    try {
      final resp = await httpInstance.get<AttionFriendBean>(
        url: 'blogger/friends/list',
        queryMap: body,
        complete: AttionFriendBean.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  // 获取分类(包含固定和已选的)
  Future<List<AttionFriendBean>?> getUserFansList(Map<String, dynamic>? body1,
      {int? page = 0, int? pageSize = 30}) async {
    Map<String, dynamic>? body = body1 ?? {};
    body["page"] = page;
    body["pageSize"] = pageSize;
    try {
      final resp = await httpInstance.get<AttionFriendBean>(
        url: 'user/fansList',
        queryMap: body,
        complete: AttionFriendBean.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  Future<List<CommunityTopicModel>?> getHotTopic() async {
    try {
      final resp = await httpInstance.get<CommunityTopicModel>(
        url: 'topic/list',
        queryMap: {
          'hot': true,
        },
        complete: CommunityTopicModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<CommunityTopicModel>?> getTopic() async {
    try {
      final resp = await httpInstance.get<CommunityTopicModel>(
        url: 'topic/list',
        complete: CommunityTopicModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<CommunityTopicModel?> getTopicInfo({
    required String topic,
  }) async {
    try {
      final resp = await httpInstance.get<CommunityTopicModel>(
        url: 'topic/info',
        queryMap: {
          'name': topic,
        },
        complete: CommunityTopicModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  Future<Tuple3<String, String, List<CommunityModel>?>> getDynamicList({
    required int sortType,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'community/dynamic/list',
        queryMap: {
          'classifyType': 1,
          'sortType': sortType,
          'page': page,
          'pageSize': pageSize,
        },
        requestEntireModel: true,
      );
      final List<dynamic> rawData = resp['data'];
      if (rawData.isEmpty) {
        return const Tuple3('', '', []);
      }

      final List<CommunityModel> data =
          rawData.map((e) => CommunityModel.fromJson(e)).toList();

      return Tuple3(resp['domain'], resp['mp4Domain'], data);
    } catch (e) {
      return const Tuple3('', '', []);
    }
  }

  Future<CommunityModel?> getDynamicInfo({
    required int dynamicId,
  }) async {
    try {
      final resp = await httpInstance.get<CommunityModel>(
        url: 'community/dynamic/dynamicInfo',
        queryMap: {
          'dynamicId': dynamicId,
        },
        complete: CommunityModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  Future<Tuple3<String, String, List<CommunityModel>?>>
      getAttentionDynamicList({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'community/dynamic/attentionList',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        requestEntireModel: true,
      );
      final List<dynamic> rawData = resp['data'];
      if (rawData.isEmpty) {
        return const Tuple3('', '', []);
      }

      final List<CommunityModel> data =
          rawData.map((e) => CommunityModel.fromJson(e)).toList();

      return Tuple3(resp['domain'], resp['mp4Domain'], data);
    } catch (e) {
      return const Tuple3('', '', []);
    }
  }

  Future<bool> feedbackRelease({
    required FeedbackReleaseModel model,
  }) async {
    try {
      final _ = await httpInstance.post(
        url: "sys/feedback",
        body: model.toJson(),
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> communityRelease({
    required CommunityReleaseModel model,
  }) async {
    try {
      final _ = await httpInstance.post(
        url: "community/dynamic/release",
        body: model.toJson(),
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> communityPraise({
    required int dynamicId,
    required bool isLike,
  }) async {
    try {
      String apiUrl = '';
      if (isLike == true) {
        apiUrl = "community/dynamic/unLike";
      } else {
        apiUrl = "community/dynamic/like";
      }
      final _ = await httpInstance.post(
        url: apiUrl,
        body: {
          'dynamicId': dynamicId,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> communityPraise2({
    required int dynamicId,
    required bool isLike,
  }) async {
    try {
      try {
        await httpInstance.post(
          url: isLike == true ? 'video/cancelVideoLike' : 'video/likeVideo',
          body: {"videoId": dynamicId},
        );
        return true;
      } catch (e) {
        return false;
      }
    } catch (e) {
      return false;
    }
  }

  Future<bool> toggleVideoLike(int videoId, {required bool? like}) async {
    try {
      await httpInstance.post(
        url: like == true ? 'video/cancelVideoLike' : 'video/likeVideo',
        body: {"videoId": videoId},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> communityAttention({
    required int toUserId,
    required bool isAttention,
  }) =>
      toggleAttentionUser(toUserId, attention: isAttention);

  Future<bool> commentPraise({
    required int commentId,
    required bool isLike,
  }) async {
    try {
      String apiUrl = '';
      if (isLike == true) {
        apiUrl = "community/dynamic/comment/unLike";
      } else {
        apiUrl = "community/dynamic/comment/saveLike";
      }
      final _ = await httpInstance.post(
        url: apiUrl,
        body: {
          'commentId': commentId,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  ///购买帖子
  Future<bool> buyDynamic({
    required int dynamicId,
  }) async {
    try {
      final _ = await httpInstance.post(
        url: 'community/dynamic/pur',
        body: {
          'dynamicId': dynamicId,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }
}
