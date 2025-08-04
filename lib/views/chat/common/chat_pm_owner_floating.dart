import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tencent_cloud_chat_common/data/group_profile/tencent_cloud_chat_group_profile_data.dart';
import 'package:tencent_cloud_chat_plus/tencent_cloud_chat_plus.dart';

import '../../../assets/styles.dart';
import '../../../components/safe_state.dart';
import '../../../routes/app_routes_jump.dart';
import '../../../services/user_service.dart';
import '../../../tencent_cloud/tencent_cloud_chat_extenstion.dart';
import '../../../utils/color.dart';
import '../../../utils/extension.dart';

class ChatPmOwnerFloating extends StatefulWidget {
  final String groupID;
  const ChatPmOwnerFloating(this.groupID, {super.key});

  @override
  State<ChatPmOwnerFloating> createState() => _ChatPmOwnerFloatingState();
}

class _ChatPmOwnerFloatingState extends SafeState<ChatPmOwnerFloating> {
  late final StreamSubscription _groupProfileDataSubs;
  int? _owerUserId;
  bool _owerIsMe = true;
  @override
  void initState() {
    _groupProfileDataSubs = TencentCloudChatPlusUtils.event.listenGroup(
      (e) {
        setState(() => _resetOwnerId());
      },
      test: (e) =>
          e.currentUpdatedFields ==
          TencentCloudChatGroupProfileDataKeys.membersChange,
    );
    _resetOwnerId();
    super.initState();
  }

  @override
  void dispose() {
    _groupProfileDataSubs.cancel();
    super.dispose();
  }

  void _resetOwnerId() {
    final owner = TencentCloudChatPlusUtils.group.getGroupOwner(widget.groupID);
    if (owner == null) return;
    _owerUserId = owner.userID.maybeIntUserId;
    _owerIsMe = _owerUserId == Get.find<UserService>().user.userId;
  }

  @override
  Widget build(BuildContext context) => (_owerUserId == null || _owerIsMe)
      ? const SizedBox.shrink()
      : Container(
          decoration: BoxDecoration(
            color: COLOR.chatPrimary,
            borderRadius: Styles.borderRadius.left(20.w),
          ),
          height: 44.w,
          width: 74.w,
          alignment: Alignment.center,
          child: Text(
            '私聊\n群主',
            style: TextStyle(color: COLOR.white, fontSize: 14.w),
          ),
        ).onTap(() => Get.toChatPrivateMessage(_owerUserId!));
}
