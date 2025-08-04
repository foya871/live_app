import 'package:flutter/material.dart';
import 'package:flutter_fadein/flutter_fadein.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tencent_cloud_chat_common/utils/tencent_cloud_chat_utils.dart';

import '../../../../components/safe_state.dart';
import '../../../../model/anchor/group_member_info_resp.dart';
import '../../../../routes/app_routes_jump.dart';
import '../../../../utils/color.dart';
import '../../../../utils/extension.dart';
import '../chat_fans_tickcet_type_flag.dart';
import '../chat_vip_type_flag.dart';
import 'call/data/chat_group_member_info_cache.dart';

class ChatMessageSenderNameCell extends StatefulWidget {
  final String? groupID;
  final String senderName;
  final int? senderUserId;
  final bool isSelf;

  const ChatMessageSenderNameCell({
    super.key,
    required this.groupID,
    required this.senderName,
    required this.senderUserId,
    required this.isSelf,
  });

  @override
  State<StatefulWidget> createState() => _State();
}

class _State extends SafeState<ChatMessageSenderNameCell> {
  late Future<GroupMemberInfoResp?>? _info;
  bool _showFlag = false;
  @override
  void initState() {
    final isGroup = TencentCloudChatUtils.checkString(widget.groupID) != null;
    if (isGroup) {
      _info = ChatGroupMemberInfoCacheManager.getOrPut(widget.groupID!)
          .get(widget.senderUserId);
    }
    _showFlag = isGroup;
    super.initState();
  }

  Widget _buildFlags() => FutureBuilder(
        future: _info,
        builder: (context, snapshot) {
          final data = snapshot.data;
          if (data == null) return const SizedBox.shrink();
          return Row(
            children: [
              FadeIn(
                duration: const Duration(milliseconds: 500),
                child: ChatVipTypeFlag(vipType: data.vipType),
              ),
              4.horizontalSpace,
              FadeIn(
                duration: const Duration(milliseconds: 500),
                child: ChatFansTickcetTypeFlag(data.ticketType),
              ),
            ],
          );
        },
      );

  Widget _buildName() => Text(
        widget.senderName,
        style: TextStyle(
          color: COLOR.color_808080,
          fontSize: 12.w,
          fontWeight: FontWeight.w500,
        ),
      );

  @override
  Widget build(BuildContext context) {
    var children = <Widget>[
      _buildName(),
      if (_showFlag) _buildFlags(),
    ];
    if (widget.isSelf) {
      children = children.reversed.toList();
    }
    children = children.joinWidth(4.w);

    return Container(
      margin: EdgeInsets.only(bottom: 6.w),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment:
            widget.isSelf ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: children,
      ),
    ).onOpaqueTap(() {
      if (widget.senderUserId == null) return;
      Get.toUserMainHome(widget.senderUserId!);
    });
  }
}
