import 'dart:convert';

import 'package:json2dart_safe/json2dart.dart';
import 'package:tencent_cloud_chat_common/tencent_cloud_chat.dart';

// 从服务器发的消息标志
class TencentCloudChatCloudCustomData {
  final bool bgMsg;
  TencentCloudChatCloudCustomData(Map<String, dynamic> json)
      : bgMsg = json.asBool('bgMsg');

  static TencentCloudChatCloudCustomData? fromMessage(V2TimMessage? message) {
    final cloudCustomData = message?.cloudCustomData;
    if (cloudCustomData == null) return null;
    try {
      final json = jsonDecode(cloudCustomData);
      return TencentCloudChatCloudCustomData(json);
    } catch (e) {
      return null;
    }
  }
}
