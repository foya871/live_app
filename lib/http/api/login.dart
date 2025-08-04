/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-23 14:22:34
 * @LastEditors: wangdazhuang
 * @LastEditTime: 2025-03-12 17:01:00
 * @FilePath: /live_app/lib/http/api/login.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */

import 'dart:async';
import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:live_app/http/http_service.dart';
import 'package:live_app/model/advertisements/ad_resp_model.dart';
import 'package:live_app/model/user/user_info_model.dart';
import 'package:live_app/services/storage_service.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart' hide Response;
import 'package:live_app/utils/logger.dart';

//登录
Future<bool> loginAPI(String deviceId) async {
  String? params;
  if (kIsWeb) {
    var ppp = Uri.base.queryParameters;
    params = jsonEncode(ppp).toString();
  } else {
    final text = await Clipboard.getData(Clipboard.kTextPlain);
    final content = text?.text;
    if (content != null && content.isNotEmpty) {
      logger.d('text from paste board >>> $content');
    }
    params = content;
  }

  final localStore = Get.find<StorageService>();
  try {
    UserInfo? resp = await httpInstance.post<UserInfo>(
        url: "user/traveler",
        body: {
          "deviceId": deviceId,
          'code': params,
          'chCode': const String.fromEnvironment('CHANNEL'),
        },
        complete: UserInfo.fromJson);
    if (resp == null || resp.token?.isEmpty == true) return false;
    localStore.saveUserInfo(resp);
    return true;
  } catch (_) {
    return false;
  }
}

///账号密码登录
Future<UserInfo?> loginByAccount(
    String account, String password, bool isLogin) async {
  try {
    UserInfo? resp = await httpInstance.post(
        url: isLogin ? "user/account/login" : 'user/register',
        body: {
          "account": account,
          "password": password,
        },
        complete: UserInfo.fromJson);
    if (resp == null || resp.token?.isEmpty == true) return null;
    return resp;
  } catch (_) {
    return null;
  }
}

//拉取广告
Future<bool> fecthAllAds() async {
  try {
    final ads = await httpInstance.get<AdRspModel>(
        url: 'sys/advertisement/list', complete: AdRspModel.fromJson);
    if (ads is AdRspModel) {
      final t = DateTime.now().millisecondsSinceEpoch;
      final advertisementInfos = ads.advertisementInfos ?? [];
      // 过滤掉过期广告
      List<AdvertisementInfos> unOverdueAds = advertisementInfos
          .where(
              (v) => DateTime.parse(v.adStopTime!).millisecondsSinceEpoch > t)
          .toList();
      ads.advertisementInfos = unOverdueAds;
      final localStore = Get.find<StorageService>();
      localStore.setAdvertisement(ads);
      return true;
    }
    return false;
  } catch (e) {
    // ignore
    return false;
  }
}
