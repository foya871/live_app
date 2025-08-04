import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tencent_cloud_chat_common/base/tencent_cloud_chat_theme_widget.dart';
import 'package:tencent_cloud_chat_common/cross_platforms_adapter/tencent_cloud_chat_screen_adapter.dart';
import 'package:tencent_cloud_chat_common/data/theme/color/color_base.dart';
import 'package:tencent_cloud_chat_common/data/theme/text_style/text_style.dart';
import 'package:tencent_cloud_chat_conversation/widgets/tencent_cloud_chat_conversation_item.dart';

import '../../../../components/circle_image.dart';

/// [TencentCloudChatConversationItem]
/// [TencentCloudChatConversationItemState.conversationInner]
/// [TencentCloudChatConversationItemAvatarState.defaultBuilder]
/// [TencentCloudChatConversationItemContentState.defaultBuilder]

class ChatFakeConverstionItem extends StatelessWidget {
  final String avatar;
  final String name;
  final String desc;
  final VoidCallback onTap;
  const ChatFakeConverstionItem({
    super.key,
    required this.avatar,
    required this.name,
    required this.desc,
    required this.onTap,
  });

  Widget _buildAvatar() => CircleImage.asset(avatar, size: 40.w);

  Widget _buildContent(
          {required TencentCloudChatTextStyle textStyle,
          required TencentCloudChatThemeColors colorTheme}) =>
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            name,
            style: TextStyle(
              fontSize: textStyle.fontsize_14,
              fontWeight: FontWeight.w600,
              color: colorTheme.conversationItemShowNameTextColor,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            desc,
            style: TextStyle(
              fontSize: textStyle.fontsize_12,
              fontWeight: FontWeight.w400,
              color: colorTheme.conversationItemLastMessageTextColor,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          )
        ],
      );

  @override
  Widget build(BuildContext context) => TencentCloudChatThemeWidget(
        build: (context, colorTheme, textStyle) => Material(
          color: colorTheme.backgroundColor,
          child: InkWell(
            onTap: onTap,
            child: Container(
              padding: EdgeInsets.symmetric(
                vertical: TencentCloudChatScreenAdapter.getHeight(12),
                horizontal: TencentCloudChatScreenAdapter.getWidth(20),
              ),
              child: Row(
                children: [
                  _buildAvatar(),
                  6.horizontalSpace,
                  _buildContent(colorTheme: colorTheme, textStyle: textStyle),
                  const Spacer(),
                ],
              ),
            ),
          ),
        ),
      );
}
