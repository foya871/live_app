part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiUser on _Api {
  // 关注
  Future<bool> attentionUser(int userId) async {
    try {
      await httpInstance.post(
        url: 'user/attention',
        body: {'toUserId': userId},
      );
      EventBusInst.fire(UserAttentionEvent(userId: userId, attention: true));
      return true;
    } catch (e) {
      return false;
    }
  }

  // 取消关注
  Future<bool> cancelAttentionUser(int userId) async {
    try {
      await httpInstance.post(
        url: 'user/attention/cancel',
        body: {'toUserId': userId},
      );
      EventBusInst.fire(UserAttentionEvent(userId: userId, attention: false));
      return true;
    } catch (e) {
      return false;
    }
  }

  // toogle关注
  Future<bool> toggleAttentionUser(int userId, {required bool? attention}) =>
      attention == true ? cancelAttentionUser(userId) : attentionUser(userId);

  ///在线/同城
  Future<List<BloggerBaseModel>?> getNearBy({
    required int page,
    required int pageSize,
    String? bodyShape,
    String? cityName,
    String? emotion,
    int? endAge,
    int? endHeight,
    int? endWeight,
    String? intention,
    required int loadType,
    String? prefer,
    int? startAge,
    int? startHeight,
    int? startWeight,
    String? searchWord,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'user/nearby/list',
        queryMap: {
          'bodyShape': bodyShape,
          'cityName': cityName,
          'emotion': emotion,
          'endAge': endAge,
          'endHeight': endHeight,
          'endWeight': endWeight,
          'intention': intention,
          'loadType': loadType,
          'page': page,
          'pageSize': pageSize,
          'prefer': prefer,
          'startAge': startAge,
          'startHeight': startHeight,
          'startWeight': startWeight,
          'searchWord': searchWord
        },
        complete: BloggerBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  // 腾讯登陆后上报
  Future<bool> userStartApp() async {
    try {
      await httpInstance.get(url: 'user/startApp');
      return true;
    } catch (e) {
      return false;
    }
  }

  // 用户关注列表(无分页，只返回用户id)
  Future<List<int>?> getAttentionAllIdList() async {
    try {
      final resp = await httpInstance.get(
        url: 'user/attentionAllIdList',
      );
      if (resp case {'data': List data} when data.every((e) => e is int)) {
        return List<int>.from(data);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  //获取vip用户每日福利领取状态
  Future<UserDailyVipWelfareStatus?> getUserDailyVipWelfareStatus() async {
    try {
      final resp = await httpInstance.get(
        url: 'user/getDailyVipWelfareStatus',
        complete: UserDailyVipWelfareStatus.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  //vip用户每日福利领取
  Future<bool> receiveUserDailyVipWelfare(int type) async {
    try {
      await httpInstance.post(
        url: 'user/dailyVipWelfareReceive',
        body: {'type': type},
      );
      return true;
    } catch (e) {
      return false;
    }
  }
}
