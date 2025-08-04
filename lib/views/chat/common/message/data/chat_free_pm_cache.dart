import 'package:tencent_cloud_chat_common/utils/tencent_cloud_chat_utils.dart';

// 私聊不扣私信次数的user
final class ChatFreePmCache {
  ChatFreePmCache._();
  static final _userIDs = <String>{};

  static bool has(String? userID) {
    if (TencentCloudChatUtils.checkString(userID) == null) {
      return false;
    }
    return _userIDs.contains(userID);
  }

  static void add(String? userID) {
    if (TencentCloudChatUtils.checkString(userID) == null) {
      return;
    }
    _userIDs.add(userID!);
  }

  // TODO:删除,每次打开聊天都会刷新,不删也没关系
  // static void del(String userID) => _userIDs.remove(userID);
}
