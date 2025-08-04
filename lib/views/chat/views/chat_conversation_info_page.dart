import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../components/base_page/base_error_widget.dart';
import '../../../components/base_page/base_loading_widget.dart';
import '../../../components/divider/default_divider.dart';
import '../../../components/easy_button.dart';
import '../../../components/easy_load_switch.dart';
import '../../../generate/app_image_path.dart';
import '../../../utils/color.dart';
import '../../../utils/enum.dart';
import '../../../utils/extension.dart';
import '../controllers/chat_conversation_info_page_controller.dart';

class ChatConversationInfoPage
    extends GetView<ChatConversationInfoPageController> {
  const ChatConversationInfoPage({super.key});

  AppBar _buildAppBar() => AppBar(title: const Text('聊天资料'));

  Widget _buildTile({required Widget child, VoidCallback? onTap}) =>
      EasyButton.child(
        child,
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 18.5.w, horizontal: 14.w),
        onTap: onTap,
        enableLoading: false,
      );

  Widget _buildLeading(String text) => Text(
        text,
        style: TextStyle(
          fontSize: 15.w,
          fontWeight: FontWeight.w500,
          color: COLOR.color_333333,
        ),
      );

  Widget _buildSwitch({
    required bool initValue,
    required Future<bool> Function() futureGetter,
    ValueCallback<bool>? onChange,
    required EasyLoadSwitchController switchController,
  }) =>
      EasyLoadSwitch(
        initValue: initValue,
        activeColor: COLOR.color_27d4d0,
        inactiveColor: COLOR.color_E9E9EB,
        activeSpinColor: COLOR.color_27d4d0,
        inactiveSpinColor: COLOR.color_27d4d0,
        futureGetter: futureGetter,
        onChange: onChange,
        controller: switchController,
      );

  Widget _buildAlias() => _buildTile(
        onTap: controller.aliasInputFocusNode.toggleFocus,
        child: SizedBox(
          height: 30.w,
          child: Row(
            children: [
              _buildLeading('备注名'),
              70.horizontalSpace,
              Expanded(
                child: TextField(
                  controller: controller.aliasInputController,
                  focusNode: controller.aliasInputFocusNode,
                  autofocus: false,
                  decoration: InputDecoration(
                    hintText: controller.getFriendRemark() ?? '请输入备注名',
                    hintStyle: TextStyle(
                      fontSize: 15.w,
                      color: COLOR.color_919192,
                    ),
                    border: InputBorder.none,
                  ),
                  buildCounter: (context,
                          {required currentLength,
                          required isFocused,
                          required maxLength}) =>
                      null,
                  maxLength: controller.maxAliasLen,
                ),
              )
            ],
          ),
        ),
      );

  Widget _buildPin() => _buildTile(
        onTap: controller.pinLoadSwitchController.toggleIfIdle,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildLeading('置顶聊天'),
            _buildSwitch(
              initValue: controller.conversation.isPinned ?? false,
              futureGetter: controller.onTogglePinConversation,
              switchController: controller.pinLoadSwitchController,
            ),
          ],
        ),
      );

  Widget _buildDeleteConversation() => _buildTile(
        onTap: controller.onTapDeleteConversation,
        child: Row(
          children: [
            _buildLeading('删除会话'),
          ],
        ),
      );

  Widget _buildClearMsg() => _buildTile(
        onTap: controller.onTapClearConversationMessage,
        child: Row(
          children: [
            _buildLeading('清空消息'),
          ],
        ),
      );

  Widget _buildAttention() => _buildTile(
        onTap: controller.onTapToggleAttention,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildLeading(
                controller.bloggerFriendInfo.attention ? '取消关注' : '关注'),
            Image.asset(
              AppImagePath.chat_right_arrow,
              width: 16.w,
              height: 16.w,
            )
          ],
        ),
      );

  Widget _buildFriend() => _buildTile(
        onTap: controller.friendLoadSwitchController.toggleIfIdle,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildLeading('加为好友'),
            _buildSwitch(
              initValue: controller.bloggerFriendInfo.friend,
              futureGetter: controller.onTapToggleFriend,
              onChange: (v) =>
                  controller.bloggerFriendInfo.onToggleAttentionSuccess(),
              switchController: controller.friendLoadSwitchController,
            ),
          ],
        ),
      );

  Widget _buildBody() => CustomScrollView(
        slivers: [
          _buildAlias().sliver,
          _buildPin().sliver,
          _buildDeleteConversation().sliver,
          _buildClearMsg().sliver,
          DefaultDivider(
            height: 6.w,
            thickness: 10.w,
          ).sliver,
          _buildAttention().sliver,
          _buildFriend().sliver,
        ],
      );

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: _buildAppBar(),
        body: controller.obx(
          (_) => _buildBody(),
          onLoading: const BaseLoadingWidget(),
          onError: (_) => BaseErrorWidget(onTap: controller.fetchData),
        ),
      );
}
