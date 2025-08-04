import 'package:live_app/tencent_cloud/tencent_cloud_chat_extenstion.dart';
import 'package:tencent_cloud_chat_common/tencent_cloud_chat.dart';
import 'package:tencent_cloud_chat_plus/tencent_cloud_chat_plus.dart';

class ChatConversationFilters {
  ChatConversationFilters._();

  // 全部的会话(自已以外)
  static bool allExceptSelf(V2TimConversation c) => !c.isSelf;

  // 腾讯的有bug，会在打视频后会生成一个自己的会话
  // 私聊会话(自己以外)
  static bool c2cExceptSelf(V2TimConversation c) => c.isC2C && !c.isSelf;

  // 群聊会话
  static bool group(V2TimConversation c) => c.isGroup;

  // 有未读
  static bool c2cUnread(V2TimConversation c) =>
      c2cExceptSelf(c) && (c.unreadCount ?? 0) > 0;

  // 是否在关注
  static bool Function(V2TimConversation c) makeC2CAttentionFilter(
    Iterable<int> Function() attentionListGetter,
  ) {
    bool f(V2TimConversation c) {
      if (!c2cExceptSelf(c)) return false;
      final userId = c.userID?.maybeIntUserId;
      if (userId == null) return false;
      return attentionListGetter().contains(userId);
    }

    return f;
  }
}
