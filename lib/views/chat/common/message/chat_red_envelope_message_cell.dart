import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tencent_cloud_chat_message/model/tencent_cloud_chat_message_separate_data_notifier.dart';
import 'package:tencent_cloud_chat_message/tencent_cloud_chat_message_widgets/tencent_cloud_chat_message_item.dart';

import '../../../../assets/styles.dart';
import '../../../../components/divider/default_divider.dart';
import '../../../../components/popup/dialog/future_loading_dialog.dart';
import '../../../../generate/app_image_path.dart';
import '../../../../http/api/api.dart';
import '../../../../routes/app_routes_jump.dart';
import '../../../../services/user_service.dart';
import '../../../../tencent_cloud/message_custom/message_custom_recv_red_envelope.dart';
import '../../../../tencent_cloud/message_custom/message_custom_send_red_envelope.dart';
import '../../../../utils/color.dart';
import '../../../../utils/enum.dart';
import '../../../../utils/extension.dart';
import '../popup/chat_recv_red_envelop_dialog.dart';

// 发送
class ChatSendRedEnvelopeMessageCell extends _RedEnvelopeCell {
  ChatSendRedEnvelopeMessageCell({
    super.key,
    required super.data,
    required super.methods,
    required MessageCustomSendRedEnvelope message,
  }) : super(
          isSend: true,
          reId: message.reId,
          senderId: message.senderId,
          showText: message.showText,
          onTap: (context) async {
            // 私聊红包，不能自己领
            // 群聊红包，可以自己领
            if (message.redType == ChatRedEnvelopeTypeEnum.user) {
              if (message.senderId == Get.find<UserService>().user.userId) {
                Get.toChatRedEnvelopeDetailById(message.reId);
                return;
              }
            }

            final future = Api.getChatRedEnvelopeDetail(message.reId);
            final resp = await FutureLoadingDialog(
              future,
              tips: '加载中...',
            ).show();
            if (resp == null) return;
            if (resp.canRecv) {
              await ChatRecvRedEnvelopDialog(
                resp,
                userID: data.userID,
                groupID: data.groupID,
              ).show();
            } else {
              Get.toChatRedEnvelopeDetailByModel(resp);
            }
          },
        );
}

// 接收
class ChatRecvRedEnvelopeMessageCell extends _RedEnvelopeCell {
  ChatRecvRedEnvelopeMessageCell({
    super.key,
    required super.data,
    required super.methods,
    required MessageCustomRecvRedEnvelope message,
  }) : super(
          isSend: false,
          reId: message.reId,
          senderId: message.senderId,
          showText: message.showText,
          onTap: (context) {
            TencentCloudChatMessageDataProviderInherited.of(context);
            Get.toChatRedEnvelopeDetailById(message.reId);
          },
        );
}

class _RedEnvelopeCell extends TencentCloudChatMessageItemBase {
  final String reId;
  final bool isSend;
  final int senderId;
  final String showText;
  final ValueCallback<BuildContext> onTap;
  const _RedEnvelopeCell({
    super.key,
    required this.reId,
    required this.isSend,
    required this.senderId,
    required this.showText,
    required this.onTap,
    required super.data,
    required super.methods,
  });

  @override
  State<StatefulWidget> createState() => _State();
}

class _State extends TencentCloudChatMessageState<_RedEnvelopeCell> {
  Widget _buildTop() => Row(
        children: [
          Image.asset(
            widget.isSend
                ? AppImagePath.chat_red_envelope_light
                : AppImagePath.chat_red_envelope_dark,
            width: 20.w,
            height: 40.w,
          ),
          5.horizontalSpace,
          Flexible(
            child: Text(
              widget.showText,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 15.w,
                color: widget.isSend ? COLOR.white : COLOR.color_CF9B66,
              ),
            ),
          ),
        ],
      );
  Widget _buildBottom() => Text(
        '金币红包',
        style: TextStyle(
          color: widget.isSend ? COLOR.white : COLOR.color_CF9B66,
          fontSize: 11.w,
        ),
      );

  @override
  Widget defaultBuilder(BuildContext context) => Container(
        width: 186.w,
        decoration: BoxDecoration(
          color: widget.isSend ? COLOR.color_FA9D3B : COLOR.color_AF6E2A,
          borderRadius: Styles.borderRadius.all(4.w),
        ),
        padding: EdgeInsets.symmetric(vertical: 10.w, horizontal: 5.w),
        alignment: Alignment.topCenter,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTop(),
            DefaultDivider(
              color: COLOR.white.withValues(alpha: 0.2),
              marginBottom: 5.w,
            ),
            _buildBottom(),
          ],
        ),
      ).onOpaqueTap(() => widget.onTap(context));
}
