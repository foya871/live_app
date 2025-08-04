import 'dart:async';

import 'package:flutter/foundation.dart';
// import 'package:flutter_voip_push_notification_v2/flutter_voip_push_notification_v2.dart';
import 'package:get/get.dart';
import 'package:live_app/views/chat/common/conversation/chat_conversation_filters.dart';
import 'package:tencent_cloud_chat_plus/tencent_cloud_chat_plus.dart';
import 'package:tencent_cloud_chat_push/tencent_cloud_chat_push.dart';

import '../../../components/announcement/entrance_ads.dart';
import '../../../http/http_service.dart';
import '../../../model/mine/service_model.dart';
import '../../../services/storage_service.dart';
import '../../../services/user_service.dart';
import '../../../utils/utils.dart';

class MainController extends GetxController {
  // FlutterVoipPushNotificationV2 _voipPush = FlutterVoipPushNotificationV2();
  final userService = Get.find<UserService>();
  static const homeIndex = 0;
  static const video = 1;
  static const forbidden = 2;
  static const chat = 3;
  static const mine = 4;

  final currentIndex = 0.obs;

  late final StreamSubscription chatUnreadSubs;
  final chatTotalUnread = 0.obs;

  void changeMainTabIndex(int i) {
    if (i != currentIndex.value) {
      currentIndex.value = i;
      if (i == 3) {
        userService.updateAll();
      }
    }
  }

  ///存储在线客服地址
  void _fetchOnLineApi() async {
    try {
      ServiceModel? resp = await httpInstance.get(
        url: 'news/customer/sign',
        complete: ServiceModel.fromJson,
      );
      if (resp == null) return;
      Get.find<StorageService>().setOneLineApI(resp.signUrl ?? '');
    } catch (_) {}
  }

  void _setChatTotalUnread(int v) {
    chatTotalUnread.value = v;
  }

  void _initChatUnreadSubs() {
    const filter = ChatConversationFilters.allExceptSelf;
    chatTotalUnread.value = TencentCloudChatPlusUtils.conversation
        .totalUnreadCountWithFilter(filter: filter);

    chatUnreadSubs =
        TencentCloudChatPlusUtils.event.listenConversationUnreadCount(
      [
        (filter, _setChatTotalUnread),
      ],
    );
  }

  @override
  void onInit() {
    final tabIndex = Utils.asType<int>(Get.arguments?['tab']) ?? homeIndex;
    currentIndex.value = tabIndex;
    showAllEntranceAds();
    _initChatUnreadSubs();
    _fetchOnLineApi();
    // confurePushService();
    super.onInit();
  }

  // Future<void> confurePushService() async {
  //   await _voipPush.requestNotificationPermissions();
  //   _voipPush.onTokenRefresh.listen(
  //     (event) async {
  //       if (!kIsWeb) {
  //         final tencentCloudChatPush = TencentCloudChatPush();
  //         final result = await tencentCloudChatPush.setRegistrationID(
  //             registrationID: Get.find<StorageService>().iosPushToken);
  //         logger.d(
  //             'tencent token  result init ${result.code} ${result.errorMessage}');
  //       }
  //     },
  //   );
  //   _voipPush.configure(onMessage: onMessage, onResume: onResume);
  // }

  // ///前台推送
  // Future<dynamic> onMessage(bool isLocal, Map<String, dynamic> payload) async {
  //   // handle foreground notification
  //   logger.d("received on foreground payload: $payload, isLocal=$isLocal");
  //   return null;
  // }

  // ///后台推送
  // Future<dynamic> onResume(bool isLocal, Map<String, dynamic> payload) async {
  //   logger.d("received on background payload: $payload, isLocal=$isLocal");
  //   showLocalNotification(payload);
  //   return null;
  // }

  // showLocalNotification(Map<String, dynamic> notification) {
  //   String alert = notification["aps"]["alert"];
  //   _voipPush.presentLocalNotification(LocalNotification(
  //     alertBody: "Hello $alert",
  //     alertAction: 'view',
  //   ));
  // }

  @override
  void onClose() {
    chatUnreadSubs.cancel();
    super.onClose();
  }
}
