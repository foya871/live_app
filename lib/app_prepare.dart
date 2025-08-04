import 'dart:async';
import 'dart:io';

import 'package:device_uuid/device_uuid.dart';
import 'package:dio/dio.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart' hide Response;
import 'package:live_app/utils/m3u8_download/local_server.dart';

import 'components/base_refresh/base_refresh_style.dart';
import 'env/environment_service.dart';
import 'services/app_service.dart';
import 'services/storage_service.dart';
import 'services/user_service.dart';
import 'utils/conditional_future.dart';
import 'utils/logger.dart';
import 'utils/uuid.dart';

class AppPrepare {
  AppPrepare._();

  static Future<void> init() async {
    _setGlobalEasyRefresh();
    await Get.putAsync(() => StorageService().init());
    await _initDeviceId();
    await ScreenUtil.ensureScreenSize();
    _initServices();
  }

  static Future<void> _initDeviceId() async {
    final storageService = Get.find<StorageService>();

    String? deviceId = storageService.deviceId;

    if (deviceId == null) {
      if (GetPlatform.isWeb) {
        deviceId = UUID.generate();
      } else {
        deviceId = (await DeviceUuid().getUUID() ?? '').trim();
      }
      if (deviceId.isEmpty) {
        // ??
        exit(1);
      }
      await storageService.setDeviceId(deviceId);
    }
    logger.d('deviceId: ${storageService.deviceId}');
  }

  static void _initServices() {
    Get.lazyPut(() => UserService());
    // Get.lazyPut(() => PlayCenterDispatch());
    Get.lazyPut(() => AppService());
    if (!kIsWeb) {
      LocalServer.setup();
    }
  }

  ///选线
  static Future<void> chooseAPILines([List<String>? apis]) async {
    const String suffix = "sys/live";
    apis ??= Environment.apiList;
    if (apis.isEmpty) return;
    final option = BaseOptions(connectTimeout: const Duration(seconds: 15));
    final dio = Dio(option);
    final fs = apis.map((item) async {
      try {
        return await dio.get("$item/api/$suffix");
      } catch (e) {
        logger.d('chooseAPILines fail $item, err:$e');
        return Future.value(null);
      }
    }).toList();
    final storageService = Get.find<StorageService>();

    final res = await ConditionalFuture<Response?>(
      fs,
      (res) =>
          res != null &&
          res.statusCode != null &&
          res.statusCode! >= 200 &&
          res.statusCode! < 300,
    ).any();
    if (res != null) {
      final line = '${res.realUri.origin}/api/';
      Environment.androidiOSAPI = line;
      storageService.setLastSuccessDomain(line);
    } else if (Environment.backupApisJsonURL.isNotEmpty) {
      await _getBackupApisJson(dio);
    }
  }

  static _getBackupApisJson(Dio dio) async {
    final backupResponses = await Future.wait(
      Environment.backupApisJsonURL.map((item) async {
        try {
          final response = await dio.get(item);
          if (response.data != null) {
            return List<String>.from(response.data);
          }
        } catch (e) {
          return null;
        }
        return null;
      }),
    );
    // 获取并更新成功的备份 API 地址
    final backupApis = backupResponses.whereType<List<String>>().toList();
    if (backupApis.isNotEmpty) {
      await chooseAPILines(backupApis.first);
    }
  }

  static void _setGlobalEasyRefresh() {
    EasyRefresh.defaultHeaderBuilder = BaseRefreshStyle.defaultHeaderBuilder;
    EasyRefresh.defaultFooterBuilder = BaseRefreshStyle.defaultFooterBuilder;
  }
}
