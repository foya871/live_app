import 'dart:async';

import 'package:get/get.dart';
import 'package:tencent_cloud_chat_common/data/message/tencent_cloud_chat_message_data.dart';
import 'package:tencent_cloud_chat_common/utils/tencent_cloud_chat_utils.dart';
import 'package:tencent_cloud_chat_plus/tencent_cloud_chat_plus.dart';

import '../../../../../../http/api/api.dart';
import '../../../../../../model/anchor/group_member_info_resp.dart';
import '../../../../../../tencent_cloud/tencent_cloud_chat_extenstion.dart';

const _batchMax = 50; //数量阈值

class _Req {
  final int userId;
  bool requesting = false;
  final completer = Completer<GroupMemberInfoResp?>();
  _Req(this.userId);
}

//避免高频请求
class ChatGroupMemberInfoCache {
  final String groupID;
  final _reqs = <_Req>[];
  late final Timer _timer;

  ChatGroupMemberInfoCache(this.groupID) {
    _timer = Timer.periodic(
      const Duration(milliseconds: 1000),
      (_) => _trySend(isTimer: true),
    );
  }

  void dispose() {
    _timer.cancel();
  }

  Future<GroupMemberInfoResp?> get(int? userId, {bool trySend = true}) async {
    if (userId == null) return null;
    var req = _reqs.firstWhereOrNull((e) => e.userId == userId);
    if (req != null) return req.completer.future;
    req = _Req(userId);
    _reqs.add(req);
    if (trySend) {
      _trySend(isTimer: false);
    }
    return req.completer.future;
  }

  void push(List<int> userIds) {
    if (userIds.isEmpty) return;
    for (final userId in userIds) {
      get(userId, trySend: false);
    }
    _trySend(isTimer: false);
  }

  void _trySend({required bool isTimer}) {
    final batch = <int, _Req>{};
    for (final r in _reqs) {
      if (!r.completer.isCompleted && !r.requesting) {
        batch[r.userId] = r;
        if (batch.length >= _batchMax) break;
      }
    }

    if (batch.isEmpty) return;
    // 要么到达数量，要么达到时间才发送请求
    if (!isTimer && batch.length < _batchMax) return;

    batch.forEach((_, v) => v.requesting = true);
    Api.queryBloggerGroupMemberInfo(
      members: batch.keys.toList(),
      groupID: groupID,
    ).then((data) {
      if (data != null) {
        for (final d in data) {
          batch[d.userId]?.completer.complete(d);
        }
      }
      batch.forEach((_, v) {
        if (!v.completer.isCompleted) {
          v.completer.complete();
        }
      });
    }).whenComplete(() {
      batch.forEach((_, v) => v.requesting = false);
      _trySend(isTimer: false); // 循环
    });
  }
}

class ChatGroupMemberInfoCacheManager {
  static final _caches = <String, ChatGroupMemberInfoCache>{};
  static StreamSubscription? _messageEventSubs;

  static init() {
    _messageEventSubs?.cancel();
    _messageEventSubs = TencentCloudChatPlusUtils.event.listenMessage(
      _handleMessageList,
      test: (_) =>
          _.currentUpdatedFields ==
              TencentCloudChatMessageDataKeys.messageList &&
          TencentCloudChatUtils.checkString(_.currentOperateGroupID) != null,
    );
  }

  static void dispose() {
    _messageEventSubs?.cancel();
    _messageEventSubs = null;
  }

  static void _handleMessageList(TencentCloudChatMessageData event) {
    final groupID = event.currentOperateGroupID!;
    final cache = getOrPut(groupID);
    final userIds = event.messageListMap.keys
        .map((userID) => userID.maybeIntUserId)
        .nonNulls
        .toList();
    cache.push(userIds);
  }

  static ChatGroupMemberInfoCache getOrPut(String groupID) =>
      _caches.putIfAbsent(groupID, () => ChatGroupMemberInfoCache(groupID));

  static ChatGroupMemberInfoCache? get(String groupID) => _caches[groupID];

  static void delete(String? groupID) => _caches.remove(groupID)?.dispose();
}
