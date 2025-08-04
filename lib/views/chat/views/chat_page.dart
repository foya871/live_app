import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_swipe_action_cell/core/cell.dart';
import 'package:get/get.dart';
import 'package:tencent_cloud_chat_common/components/component_config/tencent_cloud_chat_conversation_config.dart';
import 'package:tencent_cloud_chat_common/tencent_cloud_chat.dart';
import 'package:tencent_cloud_chat_conversation/tencent_cloud_chat_conversation.dart';
import 'package:tencent_cloud_chat_conversation/tencent_cloud_chat_conversation_builders.dart';
import 'package:tencent_cloud_chat_plus/tencent_cloud_chat_plus.dart';

import '../../../assets/styles.dart';
import '../../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import '../../../utils/color.dart';
import '../../../utils/extension.dart';
import '../common/chat_unread_count_badge.dart';
import '../common/message/chat_conversation_online_service_cell.dart';
import '../common/message/chat_conversation_system_notice_cell.dart';
import '../controllers/chat_page_controller.dart';

class ChatPage extends GetView<ChatPageController> {
  const ChatPage({super.key});

  Widget _buildTabBar() => TabBar(
        tabs: ChatPageController.tabs.mapIndexed((i, e) {
          if (i == ChatPageController.tabIndexC2C) {
            return Obx(
              () => ChatUnreadCountBadge.count(
                count: controller.c2cUnreadCount.value,
                child: Text(e),
              ),
            );
          } else if (i == ChatPageController.tabIndexAttention) {
            return Obx(
              () => ChatUnreadCountBadge.count(
                count: controller.attentionUnreadCount.value,
                child: Text(e),
              ),
            );
          } else {
            return ChatUnreadCountBadge.count(child: Text(e));
          }
        }).toList(),
        dividerHeight: 0,
        tabAlignment: TabAlignment.center,
        indicator: EasyFixedIndicator(
          color: COLOR.chatPrimary,
          width: 20.w,
          height: 4.w,
          borderRadius: Styles.borderRadius.all(2.w),
        ),
        labelStyle: TextStyle(
          color: COLOR.chatPrimary,
          fontSize: 20.w,
          fontWeight: FontWeight.w500,
        ),
        unselectedLabelStyle: TextStyle(
          color: COLOR.color_262626,
          fontSize: 16.w,
          fontWeight: FontWeight.w500,
        ),
      );

  Widget _buildConversation(bool Function(V2TimConversation) filter) {
    return TencentCloudChatConversation(
      config: TencentCloudChatConversationConfig(conversationFilter: filter),
      builders: TencentCloudChatConversationBuilders(
        conversationHeaderBuilder: ({textEditingController}) =>
            const SizedBox.shrink(),
        conversationListHeaderBuilder: () {
          return Column(
            children: [
              const ChatConversationSystemNoticeCell(),
              const ChatConversationOnlineServiceCell(),
            ].joinHeight(1.w, tail: true),
          );
        },
        conversationItemAvatarBuilder: (conversation, isOnline) {
          return TencentCloudChatPlusConversationItemAvatar(conversation);
        },
        conversationItemSwipeActionBuilder: (conversation) {
          return [
            SwipeAction(
              title: '删除',
              onTap: (CompletionHandler handler) => conversation.delete(),
              color: COLOR.color_FE6063,
              style: TextStyle(fontSize: 15.w, fontWeight: FontWeight.w500),
            ),
            SwipeAction(
              title: '清空',
              onTap: (CompletionHandler handler) => conversation.clearMessage(),
              color: COLOR.color_FF9A22,
              style: TextStyle(fontSize: 15.w, fontWeight: FontWeight.w500),
            ),
            SwipeAction(
              title: conversation.isPin ? tL10n.unpin : tL10n.pin,
              onTap: (CompletionHandler handler) => conversation.togglePin(),
              color: COLOR.color_25D4D0,
              style: TextStyle(fontSize: 15.w, fontWeight: FontWeight.w500),
            ),
          ];
        },
      ),
    );
  }

  Widget _buildTabBarView() => TabBarView(children: [
        _buildConversation(ChatPageController.c2cFilter),
        _buildConversation(ChatPageController.unreadFilter),
        _buildConversation(controller.attentionFilter),
        // TencentCloudChatConverstionEx(
        //   headerWidget: Column(
        //     children: [
        //       const ChatConversationSystemNoticeCell(),
        //       const ChatConversationOnlineServiceCell(),
        //     ].joinHeight(1.w, tail: true),
        //   ),
        //   builders: TencentCloudChatConversationBuilders(
        //     conversationItemContentBuilder: (conversation) {
        //       // 自定义
        //       return TencentCloudChatConversationItemContent(
        //         conversation: conversation,
        //       );
        //     },
        //   ),
        // ),

        // TencentCloudChatContact(
        //   builders: TencentCloudChatContactBuilders(
        //       // userProfileContentBuilder: ({required userFullInfo}) {
        //       //   return Container();
        //       // },
        //       // userProfileStateButtonBuilder: ({required userFullInfo}) {
        //       //   return Container();
        //       // },
        //       // userProfileDeleteButtonBuilder: ({required userFullInfo}) {
        //       //   return Container();
        //       // },
        //       ),
        // ),
      ]);

  Widget _buildBackground() => Container(
        decoration: BoxDecoration(gradient: Styles.gradient.chatPrimary),
        width: 1.sw,
        height: ScreenUtil().statusBarHeight + 56 + 20.w,
      );

  Widget _buildBody() => DefaultTabController(
        length: ChatPageController.tabs.length,
        child: Scaffold(
          body: Stack(
            children: [
              Column(
                children: [
                  Stack(
                    children: [
                      _buildBackground(),
                      Positioned.fill(
                        child: Align(
                          alignment: const Alignment(0, 0.0),
                          child: _buildTabBar(),
                        ),
                      ),
                    ],
                  ),
                  Expanded(child: _buildTabBarView()),
                ],
              ),
              // Positioned.fill(child: _buildFloating().bottomCenter),
            ],
          ),
        ),
      );

  // Widget _buildFloating() => Container(
  //       width: 336.w,
  //       height: 30.w,
  //       alignment: Alignment.center,
  //       decoration: const BoxDecoration(
  //         image: DecorationImage(
  //           image: AssetImage(AppImagePath.chat_time_tip_bg),
  //         ),
  //       ),
  //       child: TextView(
  //         text: "参与天天“签到”或“开通VIP”领免费聊天次数!",
  //         color: Colors.white,
  //         fontSize: 12.w,
  //       ),
  //     ).onTap(() => Get.toVip());

  @override
  Widget build(BuildContext context) => _buildBody();
}
