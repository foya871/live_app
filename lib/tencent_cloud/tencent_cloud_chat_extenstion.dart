import 'package:tencent_cloud_chat_common/components/components_definition/tencent_cloud_chat_component_builder_definitions.dart';
import 'package:tencent_cloud_chat_common/tencent_cloud_chat.dart';

import 'tencent_cloud_chat_cloud_custom_data.dart';

extension MessageInputBuilderDataExtenstion on MessageInputBuilderData {
  // 必须有，否则报错
  int get intUserId => userID!.intUserId;
  // 允许为null
  int? get maybeIntUserId => (userID ?? '').maybeIntUserId;
}

extension TencentUserIdExtension on String {
  int get intUserId => int.parse(this);
  int? get maybeIntUserId => int.tryParse(this);
}

extension TencentUserIDExtension on int {
  String get tencentUserID => toString();
}

extension V2TimMessageExt on V2TimMessage {
  bool get isServerSent =>
      TencentCloudChatCloudCustomData.fromMessage(this)?.bgMsg ?? false;

  String? get soundCacheKey =>
      elemType == MessageElemType.V2TIM_ELEM_TYPE_SOUND ? msgID : null;
}
