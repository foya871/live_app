/*
 * @Author: wangdazhuang
 * @Date: 2025-03-11 17:00:58
 * @LastEditTime: 2025-03-11 21:05:59
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /live_app/lib/services/app_service.dart
 */
import 'dart:async';

import 'package:get/get.dart';
import 'package:live_app/http/api/api.dart';
import 'package:live_app/model/ai/ai_models.dart';
import 'package:live_app/utils/busy_future.dart';

import 'user_service.dart';

class AppService extends GetxService with BusyFuture {
  final userService = Get.find<UserService>();

  // <error>
  Completer<Object?> networkInitCompleter = Completer();

  AiEntranceConfigModel aiEntrance = AiEntranceConfigModel.empty();

  Future<Object?> sendNetworkInitReq() {
    Future.wait([
      refreshAudioCdnList(),
      getAiEntranceConfig(),
    ]).then((_) {
      // if (shiPinTabs.isEmpty) {
      //   networkInitCompleter.complete('首页初始化失败');
      // } else {
      //   networkInitCompleter.complete(null);
      // }
    }).onError((err, stack) {
      networkInitCompleter.complete(err ?? '初始化失败');
    });
    return networkInitCompleter.future;
  }

  Future<bool> getAiEntranceConfig() async {
    final resp = await Api.fetchAiEntranceConfig();
    if (resp == null) return false;
    aiEntrance = resp;
    return true;
  }

  Future<bool> refreshAudioCdnList() async {
    return busyFuture('audioCdn', () async {
      final resp = await Api.getAudioCdnList();
      return resp != null;
    });
  }
}
