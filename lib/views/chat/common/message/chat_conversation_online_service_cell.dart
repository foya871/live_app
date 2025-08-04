import 'package:flutter/material.dart';
import 'package:live_app/utils/ad_jump.dart';

import '../../../../generate/app_image_path.dart';
import 'chat_fake_conversation_item.dart';

class ChatConversationOnlineServiceCell extends StatelessWidget {
  const ChatConversationOnlineServiceCell({super.key});
  @override
  Widget build(BuildContext context) => const ChatFakeConverstionItem(
        avatar: AppImagePath.chat_conversation_avatar_online_service,
        name: '官方客服',
        desc: '有什么可以帮助您吗',
        onTap: kOnLineService,
      );
}
