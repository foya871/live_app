import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tencent_cloud_chat_common/tencent_cloud_chat.dart';
import 'package:tencent_cloud_chat_common/utils/tencent_cloud_chat_utils.dart';
import 'package:tencent_cloud_chat_contact/widgets/tencent_cloud_chat_user_profile_body.dart';
import 'package:tencent_cloud_chat_plus/tencent_cloud_chat_plus.dart';

import '../../../components/easy_load_switch.dart';
import '../../../components/easy_toast.dart';
import '../../../components/popup/dialog/future_loading_dialog.dart';
import '../../../http/api/api.dart';
import '../../../model/anchor/blogger_friends_info_model.dart';
import '../../../routes/routes.dart';
import '../../../tencent_cloud/tencent_cloud_chat_extenstion.dart';
import '../../../utils/extension.dart';
import '../../../utils/utils.dart';
import '../common/popup/chat_clear_message_confirm_dialog.dart';
import '../common/popup/chat_delete_conversation_confirm_dialog.dart';

///
/// see: [TencentCloudChatUserProfileBody]
///
class ChatConversationInfoPageController extends GetxController
    with StateMixin<void> {
  final maxAliasLen = 32; // 备注最大字数
  late final V2TimConversation conversation;
  late int userId;
  final aliasInputController = TextEditingController();
  final aliasInputFocusNode = FocusNode();
  late BloggerFriendsInfoModel bloggerFriendInfo;
  late V2TimUserFullInfo tencentUserInfo;
  final pinLoadSwitchController = EasyLoadSwitchController();
  final friendLoadSwitchController = EasyLoadSwitchController();

  String? getFriendRemark() {
    final userID = conversation.userID;
    final friendInfo = TencentCloudChatPlusUtils.contact.getFriendInfo(userID);
    return TencentCloudChatUtils.checkString(friendInfo?.friendRemark);
  }

  void _clearAliasInputAndRefresh() {
    aliasInputController.clear();
    change(null, status: RxStatus.success());
  }

  void _onAliasFocusNodeChange() async {
    if (aliasInputFocusNode.hasFocus) return;
    final userID = conversation.userID;
    if (TencentCloudChatUtils.checkString(userID) == null) return;
    final alias = aliasInputController.text.trim();
    final friendInfo = TencentCloudChatPlusUtils.contact.getFriendInfo(userID);
    final isFriend = friendInfo != null;
    if (isFriend) {
      if (TencentCloudChatUtils.checkString(friendInfo.friendRemark) ==
          TencentCloudChatUtils.checkString(alias)) {
        // 没有改变
        _clearAliasInputAndRefresh();
        return;
      }
    } else {
      if (TencentCloudChatUtils.checkString(alias) == null) {
        _clearAliasInputAndRefresh();
        return;
      }
    }

    await FutureLoadingDialog.lazy(
      () async {
        if (alias.isEmpty) {
          // 删除备注
          // 这里可以把设置备注的方式，考虑到通讯录数量限制，这里采用直接删好友
          if (TencentCloudChatPlusUtils.contact.getFriendInfo(userID) != null) {
            final res =
                await TencentCloudChatPlusUtils.contact.deleteFriend(userID);
            EasyToast.show((res?.isOk ?? false) ? '修改成功' : '修改失败');
          }
        } else {
          if (TencentCloudChatPlusUtils.contact.getFriendInfo(userID) == null) {
            // 加好友,同时设置备注
            final res = await TencentCloudChatPlusUtils.contact
                .addFriend(userID, remark: alias);
            EasyToast.show((res?.isOk ?? false) ? '修改成功' : '修改失败');
          } else {
            // 修改备注
            TencentCloudChatPlusUtils.contact.setFriendRemark(userID, alias);
            final res = await TencentCloudChatPlusUtils.contact
                .setFriendRemark(userID, alias);
            EasyToast.show((res?.isOk ?? false) ? '修改成功' : '修改失败');
          }
        }
      },
      tips: '修改中',
    ).show();

    _clearAliasInputAndRefresh();
  }

  Future<bool> onTogglePinConversation() async {
    final res = await conversation.togglePin();
    return res.isOk;
  }

  void onTapClearConversationMessage() {
    ChatClearMessageConfirmDialog(onConfirm: () async {
      final future = conversation.clearMessage();
      final res = await FutureLoadingDialog(future, tips: '清空中...').show();
      if (res?.isOk == true) {
        EasyToast.show('清空成功');
      }
    }).show();
  }

  void onTapDeleteConversation() {
    ChatDeleteConversationConfirmDialog(
      onConfirm: () async {
        final future = conversation.delete();
        final ok = await FutureLoadingDialog(future, tips: '删除中...').show();
        if (ok == true) {
          EasyToast.show('删除成功');
          Get.untilNamed(Routes.main);
        }
      },
    ).show();
  }

  void onTapToggleAttention() async {
    final future = Api.toggleAttentionUser(
      userId,
      attention: bloggerFriendInfo.attention,
    );
    final ok = await FutureLoadingDialog(future, tips: '操作中').show();
    if (ok == true) {
      bloggerFriendInfo.onToggleAttentionSuccess();
      EasyToast.show('操作成功');
      change(null, status: RxStatus.success());
    }
  }

  Future<bool> onTapToggleFriend() =>
      Api.toggleBloggerFriends(userId, friend: bloggerFriendInfo.friend);

  Future<void> fetchData() async {
    if (conversation.isC2C) {
      final userID = conversation.userID!;
      userId = userID.intUserId;
      final tencentInfoFuture =
          TencentCloudChatPlusUtils.common.getUserInfo(userID);
      final userInfoFuture = Api.getBloggerFriendsInfo(userId);
      final tencentInfo = await tencentInfoFuture;
      final userInfo = await userInfoFuture;
      if (tencentInfo == null || userInfo == null) {
        change(null, status: RxStatus.error());
      } else {
        tencentUserInfo = tencentInfo;
        bloggerFriendInfo = userInfo;
        change(null, status: RxStatus.success());
      }
    } else {
      // 群
      assert(false, '暂未实现');
      change(null, status: RxStatus.success());
    }
  }

  @override
  void onInit() {
    conversation = Utils.asType<V2TimConversation>(Get.arguments)!;
    aliasInputFocusNode.addListener(_onAliasFocusNodeChange);
    fetchData();
    super.onInit();
  }

  @override
  void onClose() {
    aliasInputFocusNode.dispose();
    aliasInputController.dispose();
    super.onClose();
  }
}
