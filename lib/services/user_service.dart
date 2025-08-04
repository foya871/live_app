import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../http/api/api.dart';
import '../http/http_service.dart';
import '../model/user/user_assets_model.dart';
import '../model/user/user_info_model.dart';
import '../utils/busy_future.dart';
import '../utils/enum.dart';
import '../utils/logger.dart';
import '../utils/vip_utils.dart';
import 'storage_service.dart';

class UserService extends GetxService with ChangeNotifier, BusyFuture {
//用户信息
  final _userInfo = UserInfo.fromJson({}).obs;
  // 服务器说不能发消息了，要重新获取用户信息
  final serverSayCheckPrivateMessage = false.obs;

  bool get isVipMax => VipUtils.isVipMax(
        _userInfo.value.vipType!,
        expiredVip: _userInfo.value.expiredVip!,
      );

  bool get isVip => VipUtils.isVip(
        _userInfo.value.vipType!,
        expiredVip: _userInfo.value.expiredVip!,
      );

  String get token => _userInfo.value.token!;

  String get imageDomain => _userInfo.value.imgDomain!;

  UserInfo get user => _userInfo.value;
  bool get isBlogger => _userInfo.value.isBlogger;

  bool checkGold(num gold) => assets.gold! >= gold;

  AiCostType checkAiCost({
    int? costAiNum,
    // int? costAiMovie,
    required num costGold,
  }) {
    if (costAiNum != null &&
        costAiNum > 0 &&
        costAiNum <= (_userInfo.value.aiNum ?? 0)) {
      return AiCostType.num;
    }
    // if (costAiMovie != null &&
    //     costAiMovie > 0 &&
    //     costAiMovie <= (_userInfo.value.aiMovie ?? 0)) {
    //   return AiCostType.num;
    // }
    return checkGold(costGold) ? AiCostType.gold : AiCostType.fail;
  }

  bool get isForbiddenVip => _userInfo.value.restrictEnabled == true;

  ChatSendMsgCostType checkPrivateChatCost({required bool free}) {
    if (isBlogger || isVipMax || free) return ChatSendMsgCostType.free;
    final u = _userInfo.value;
    if (u.privateChatDailyNum! > 0) return ChatSendMsgCostType.dailyNum;
    if (u.privateChatNum! > 0) return ChatSendMsgCostType.num;
    if (assets.diamond! >= 1) return ChatSendMsgCostType.diamond;
    if (assets.gold! >= 1) return ChatSendMsgCostType.gold;
    return ChatSendMsgCostType.fail;
  }

  void decPrivateChatNum(int count) {
    if (count == 0 || isBlogger || isVipMax) return;
    final user = _userInfo.value;
    final asset = _ass.value;
    final privateChatDailyNum = user.privateChatDailyNum ?? 0;
    final privateChatNum = user.privateChatNum ?? 0;
    // 1钻石=1次，不考虑小数部分
    final diamond = (asset.diamond ?? 0).truncate();
    // 1钻石=1次，不考虑小数部分
    final gold = (asset.gold ?? 0).truncate();

    int remainingCount = count;
    int costDailyNum = 0;
    int costNum = 0;
    int costDiamond = 0;
    int costGold = 0;
    // 今日次数
    if (remainingCount > 0 && privateChatDailyNum >= 0) {
      if (privateChatDailyNum >= remainingCount) {
        costDailyNum = remainingCount;
        remainingCount = 0;
      } else {
        costDailyNum = privateChatDailyNum;
        remainingCount = remainingCount - privateChatDailyNum;
      }
    }
    // 次数
    if (remainingCount > 0 && privateChatNum > 0) {
      if (privateChatNum >= remainingCount) {
        costNum = remainingCount;
        remainingCount = 0;
      } else {
        costNum = privateChatNum;
        remainingCount = remainingCount - privateChatNum;
      }
    }
    // 钻石
    if (remainingCount > 0 && diamond > 0) {
      if (diamond >= remainingCount) {
        costDiamond = remainingCount;
        remainingCount = 0;
      } else {
        costDiamond = diamond;
        remainingCount = remainingCount - diamond;
      }
    }
    // 金币
    if (remainingCount > 0 && gold > 0) {
      if (gold >= remainingCount) {
        costGold = remainingCount;
        remainingCount = 0;
      } else {
        costGold = gold;
        remainingCount = remainingCount - gold;
      }
    }

    if (remainingCount > 0) {
      // 还不够～， 就不扣了..
    }
    if (costDailyNum > 0 || costNum > 0) {
      _userInfo.update((u) {
        if (u == null) return;
        u.privateChatDailyNum = u.privateChatDailyNum! - costDailyNum;
        u.privateChatNum = u.privateChatNum! - costNum;
      });
    }
    if (costDiamond > 0 || costGold > 0) {
      _ass.update((a) {
        if (a == null) return;
        a.diamond = a.diamond! - costDiamond;
        a.gold = a.gold! - costGold;
      });
    }
  }

  Future<bool> updateAllIfEmpty() async {
    if (user.userId != 0) return true;
    return updateAll();
  }

  // Prevent Duplicate
  Future<bool> updateAll() async {
    return busyFuture('updateAll', () async {
      final ok = await Future.wait([
        updateAPIUserInfo(),
        updateAPIAssetsInfo(),
      ]);
      return ok.every((e) => e);
    });
  }

  // Prevent Duplicate
  Future<bool> updateAPIUserInfo() {
    return busyFuture('updateUser', _updateAPIUserInfo);
  }

  Future<bool> _updateAPIUserInfo() async {
    try {
      final s = await httpInstance.post(
          url: "user/base/info", complete: UserInfo.fromJson);
      if (s is UserInfo == false) {
        return false;
      }
      final beforeUserId = _userInfo().userId;
      _userInfo.value = s;
      _saveUserInfo(s);
      if (beforeUserId != _userInfo().userId && beforeUserId != 0) {
        notifyListeners();
      }
      return true;
    } catch (e) {
      logger.d("updateAPIUserInfo error:${e.toString()}");
      return false;
    }
  }

  final storageService = Get.find<StorageService>();

  void _saveUserInfo(UserInfo v) {
    _userInfo.value = v;
    storageService.saveUserInfo(v);
  }

  /// 用户的钱
  final _ass = UseAssetsModel.fromJson({}).obs;

  ///防止乱几把篡改 所以这里用get方法
  UseAssetsModel get assets => _ass.value;

  /// 更新钱
  Future<bool> updateAPIAssetsInfo() =>
      busyFuture('updateAssets', _updateAPIAssetsInfo);

  Future<bool> _updateAPIAssetsInfo() async {
    try {
      final s = await httpInstance.get(
          url: "user/acc/accountDetail", complete: UseAssetsModel.fromJson);
      if (s is UseAssetsModel == false) {
        return false;
      }
      _ass.value = s;
      _saveAssetsInfo(s);
      return true;
    } catch (e) {
      logger.d("updateAPIAssetsInfo error:${e.toString()}");
      return false;
    }
  }

  // 更新私信次数
  Future<bool> updateAPIPrivateChatNum() {
    return busyFuture('updatePrivateChatNum', () async {
      final resp = await Api.getChatPrivateChatNum();
      if (resp == null) return false;
      final info = _userInfo();
      if (info.privateChatDailyNum != resp.privateChatDailyNum ||
          info.privateChatNum != resp.privateChatNum) {
        _userInfo.update((u) {
          if (u == null) return;
          u.privateChatDailyNum = resp.privateChatDailyNum;
          u.privateChatNum = resp.privateChatNum;
        });
      }
      return true;
    });
  }

  void _saveAssetsInfo(UseAssetsModel v) {
    _ass.value = v;
  }

  Rx<UserInfo> getUserInfo() {
    return _userInfo;
  }
}
