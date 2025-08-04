import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:tencent_cloud_chat_plus/tencent_cloud_chat_plus.dart';

import '../../../model/chat/chat_models.dart';
import '../../../services/storage_service.dart';
import '../../../utils/logger.dart';
import 'chat_and_call_initial.dart';

class ChatCallEffectInitial {
  ChatCallEffectInitial._();
  static StorageService get _storageService => Get.find<StorageService>();
  static TencentEffectApi? get _api => TencentEffectApi.getApi();

  static Future<bool> init(ChatUserSignResp resp) {
    return initInner(resp);
  }

  static Future<bool> initInner(ChatUserSignResp resp) async {
    if (kIsWeb) {
      return true;
    }
    if (!await _initLocalRes()) {
      return false;
    }
    if (!await _initLicense(
      licenseKey: resp.licenseKey,
      licenseUrl: resp.licenseUrl,
    )) {
      return false;
    }

    _initEffectMode();
    return true;
  }

  static Future<bool> _initLicense(
      {required String licenseKey, required String licenseUrl}) {
    final api = _api;
    if (api == null) return Future.value(false);
    final completer = Completer<bool>();
    api.setLicense(licenseKey, licenseUrl, (code, msg) {
      if (code != 0) {
        logger.d('tencent effect init license fail $code, $msg');
        assert(false, 'tencent effect license fail');
      }
      completer.complete(code == 0);
    });
    return completer.future;
  }

  static void _initEffectMode() {
    _api?.setEffectMode(EffectMode.PRO);
    _api?.enableEnhancedMode();
  }

  // 开启美颜
  static Future<bool> enableBeauty(bool open,
      {bool openWithDefaultEffect = true}) async {
    if (kIsWeb) return true;
    final cloud = ChatAndCallInitial.trtcCloud;
    if (open) {
      //  必须先关闭，再开启，否则第2次开启视频将不会生效
      await cloud?.enableCustomVideoProcess(false);
      await Future.delayed(const Duration(milliseconds: 10));
      final res = await cloud?.enableCustomVideoProcess(true);
      final ok = res == 0;
      if (ok && openWithDefaultEffect) {
        _initDefaultEffect();
      }
      return ok;
    } else {
      final res = await cloud?.enableCustomVideoProcess(false);
      return res == 0;
    }
  }

  static void _initDefaultEffect() {
    if (kIsWeb) return;
    // 美白-冷白
    _api?.setEffect('beauty.lutFoundationAlpha3', 40, null, null);
    // 清晰度
    _api?.setEffect('beauty.lutClearAlpha', 80, null, null);
    // 锐化
    _api?.setEffect('smooth.sharpen', 30, null, null);
    // 磨皮
    _api?.setEffect('smooth.smooth', 40, null, null);
    // 瘦脸-女神
    _api?.setEffect('basicV7.godnessFace', 30, null, null);
    // 窄脸
    _api?.setEffect('basicV7.thinFace', 5, null, null);
    // V脸
    _api?.setEffect('basicV7.vFace', 20, null, null);
    // 祛法令纹
    _api?.setEffect('beauty.removeLawLine', 30, null, null);
    // 大眼
    _api?.setEffect('basicV7.enlargeEye', 20, null, null);
    // 亮眼
    _api?.setEffect('beauty.eyeLighten', 40, null, null);
    // 祛眼袋
    _api?.setEffect('beauty.removeEyeBags', 50, null, null);
    // 瘦鼻
    _api?.setEffect('basicV7.thinNose', 20, null, null);
    // 白牙
    _api?.setEffect('beauty.toothWhiten', 40, null, null);
  }

  void pause() {
    _api?.onPause();
  }

  void resume() {
    _api?.onResume();
  }

  static Future<bool> _initLocalRes() async {
    String resourceDir = await ResPathManager.getResManager().getResPath();
    TencentEffectApi.getApi()?.setResourcePath(resourceDir);

    if (await _isCopiedRes()) {
      return true;
    } else {
      return _copyRes();
    }
  }

  static Future<bool> _isCopiedRes() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    String currentAppVersionName = packageInfo.version;
    String versionName = _storageService.tencentEffectResVer;
    return currentAppVersionName == versionName;
  }

  static Future<bool> _copyRes() {
    final completer = Completer<bool>();
    TencentEffectApi.getApi()?.initXmagic((result) async {
      if (result) {
        await _saveResCopied();
      }
      completer.complete(result);
    });
    return completer.future;
  }

  static Future<void> _saveResCopied() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    String currentAppVersionName = packageInfo.version;
    await _storageService.setTencentEffectResVer(currentAppVersionName);
  }
}
