import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tencent_cloud_chat_common/components/components_definition/tencent_cloud_chat_component_builder_definitions.dart';
import 'package:tencent_cloud_chat_common/utils/tencent_cloud_chat_utils.dart';
import 'package:tencent_cloud_chat_plus/tencent_cloud_chat_plus.dart';

import '../../../../routes/app_routes_jump.dart';
import '../../../../services/user_service.dart';
import '../../../../tencent_cloud/tencent_cloud_chat_extenstion.dart';
import '../../../../utils/extension.dart';

class ChatMessageActionCell extends StatelessWidget {
  final MessageHeaderBuilderData data;
  final MessageHeaderBuilderMethods methods;
  final MessageHeaderBuilderWidgets widgets;

  const ChatMessageActionCell(
      {required this.data,
      required this.methods,
      required this.widgets,
      super.key});

  Widget _buildC2C() => IconButton(
        onPressed: () {
          if (data.conversation == null) return;
          Get.toChatConversationInfo(data.conversation!);
        },
        icon: Icon(Icons.more_vert, size: 22.w),
      );

  Widget _buildGroup() {
    // if (kDebugMode) {
    //   return widgets.messageHeaderProfileImage;
    // }
    return AbsorbPointer(child: widgets.messageHeaderProfileImage).onOpaqueTap(
      () {
        final owner = methods.getGroupMembersInfo().owner;
        if (owner == null) return;
        if (owner.userID ==
            Get.find<UserService>().user.userId?.tencentUserID) {
          Get.toChatGroupMemberList(data.groupID!);
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) =>
      TencentCloudChatUtils.checkString(data.groupID) != null
          ? _buildGroup()
          : _buildC2C();
}
