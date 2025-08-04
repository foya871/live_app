import 'dart:async';

import 'package:get/get.dart';
import 'package:tencent_cloud_chat_plus/tencent_cloud_chat_plus.dart';

import '../../../event_bus/event_bus.dart';
import '../../../event_bus/events/user_attention_event.dart';
import '../../../http/api/api.dart';
import '../common/conversation/chat_conversation_filters.dart';

class ChatPageController extends GetxController {
  static final tabs = ['消息', '未读', '关注'];
  static const tabIndexC2C = 0;
  static const tabIndexUnread = 1;
  static const tabIndexAttention = 2;

  static const c2cFilter = ChatConversationFilters.c2cExceptSelf;
  static const unreadFilter = ChatConversationFilters.c2cUnread;
  late final attentionFilter =
      ChatConversationFilters.makeC2CAttentionFilter(() => attentionList);

  late StreamSubscription _unreadSubs;
  final c2cUnreadCount = 0.obs;
  final attentionUnreadCount = 0.obs;
  final attentionList = <int>{}.obs;

  late StreamSubscription _attentionSubs;

  void _setC2CUnreadCount(int v) {
    c2cUnreadCount.value = v;
  }

  void _setAttentionUnreadCount(int v) {
    attentionUnreadCount.value = v;
  }

  void _fetchAttentionList() async {
    final resp = await Api.getAttentionAllIdList();
    if (resp != null && resp.isNotEmpty) {
      attentionList.assignAll(resp);
    }
  }

  void _initUnreadCount() {
    c2cUnreadCount.value = TencentCloudChatPlusUtils.conversation
        .totalUnreadCountWithFilter(filter: c2cFilter);
    attentionUnreadCount.value = TencentCloudChatPlusUtils.conversation
        .totalUnreadCountWithFilter(filter: attentionFilter);
  }

  @override
  void onInit() {
    _fetchAttentionList();
    _initUnreadCount();

    _unreadSubs = TencentCloudChatPlusUtils.event.listenConversationUnreadCount(
      [
        (c2cFilter, _setC2CUnreadCount),
        (attentionFilter, _setAttentionUnreadCount),
      ],
    );

    _attentionSubs = EventBusInst.listen<UserAttentionEvent>((e) {
      if (e.attention) {
        attentionList.add(e.userId);
      } else {
        attentionList.remove(e.userId);
      }
      _initUnreadCount();
    });

    super.onInit();
  }

  @override
  void onClose() {
    _unreadSubs.cancel();
    _attentionSubs.cancel();
    super.onClose();
  }
}
