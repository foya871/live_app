import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../generate/app_image_path.dart';
import '../../../../routes/routes.dart';
import 'chat_fake_conversation_item.dart';

class ChatConversationSystemNoticeCell extends StatelessWidget {
  const ChatConversationSystemNoticeCell({super.key});
  @override
  Widget build(BuildContext context) => ChatFakeConverstionItem(
        avatar: AppImagePath.chat_conversation_avatar_system_notice,
        name: '系统通知',
        desc: '',
        onTap: () => Get.toNamed(Routes.systemNotification),
      );
}
