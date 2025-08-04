import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tencent_cloud_chat_message/tencent_cloud_chat_message_widgets/tencent_cloud_chat_message_item.dart';

import '../../../../assets/styles.dart';
import '../../../../components/image_view.dart';
import '../../../../tencent_cloud/message_custom/message_custom_gift.dart';

class ChatGiveGiftMessageCell extends TencentCloudChatMessageItemBase {
  final MessageCustomGift message;
  const ChatGiveGiftMessageCell({
    super.key,
    required this.message,
    required super.data,
    required super.methods,
  });

  @override
  State<StatefulWidget> createState() => _State();
}

class _State extends TencentCloudChatMessageState<ChatGiveGiftMessageCell> {
  @override
  Widget defaultBuilder(BuildContext context) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          ImageView(
            src: widget.message.giftImg,
            width: 20,
            height: 20,
            borderRadius: Styles.borderRadius.all(10),
          ),
          6.horizontalSpace,
          Text('赠送了 ${widget.message.giftName}'),
        ],
      );
}
