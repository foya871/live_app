import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tencent_cloud_chat_common/components/components_definition/tencent_cloud_chat_component_builder_definitions.dart';
import 'package:tencent_cloud_chat_common/utils/tencent_cloud_chat_utils.dart';
import 'package:tencent_cloud_chat_message/tencent_cloud_chat_message_header/tencent_cloud_chat_message_header.dart';
import 'package:tencent_cloud_chat_plus/tencent_cloud_chat_plus.dart';

import '../../../../http/api/api.dart';
import '../../../../model/anchor/call_relation_info_resp.dart';
import '../../../../tencent_cloud/tencent_cloud_chat_extenstion.dart';
import '../../../../utils/color.dart';
import '../../../../utils/extension.dart';
import 'chat_message_action_cell.dart';

class ChatMessageHeaderWidget extends StatelessWidget {
  final MessageHeaderBuilderWidgets widgets;
  final MessageHeaderBuilderData data;
  final MessageHeaderBuilderMethods methods;

  const ChatMessageHeaderWidget({
    super.key,
    required this.widgets,
    required this.data,
    required this.methods,
  });

  Future<CallRelationInfoResp?> _getRelationInfo() async {
    if (TencentCloudChatUtils.checkString(data.groupID) != null) {
      return null;
    }
    final userId = data.userID?.maybeIntUserId;
    if (userId == null) return null;
    return Api.getBloggerCallRelationInfoAsDialer(userId);
  }

  Widget _buildCost() => FutureBuilder(
        future: _getRelationInfo(),
        builder: (context, snapshot) {
          if (snapshot.data == null) return const SizedBox.shrink();
          final price = snapshot.data!.unitPrice;
          if (price == 0) return const SizedBox.shrink();
          return Text(
            '${price.toStringAsShort()}金币/分钟',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: COLOR.chatPrimary,
              fontSize: 12.w,
              fontWeight: FontWeight.w500,
            ),
          );
        },
      );

  @override
  Widget build(BuildContext context) {
    final newWidgets = MessageHeaderBuilderWidgets(
      messageHeaderProfileImage: const SizedBox.shrink(),
      // messageHeaderInfo: widgets.messageHeaderInfo,
      messageHeaderInfo: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 180.w),
            child: IntrinsicWidth(
              child: TencentCloudChatPlusMessageHeaderInfo(
                getGroupMembersInfo: methods.getGroupMembersInfo,
                userID: data.userID,
                groupID: data.groupID,
                conversation: data.conversation,
              ),
            ),
          ),
          10.horizontalSpace,
          Flexible(child: _buildCost()),
        ],
      ),
      messageHeaderActions:
          ChatMessageActionCell(data: data, methods: methods, widgets: widgets),
      messageHeaderMessagesSelectMode: widgets.messageHeaderMessagesSelectMode,
    );
    return TencentCloudChatMessageHeader(
      key: key,
      widgets: newWidgets,
      data: data,
      methods: methods,
    );
  }
}
