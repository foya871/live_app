import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tencent_cloud_chat_common/components/components_definition/tencent_cloud_chat_component_builder_definitions.dart';
import 'package:tencent_cloud_chat_common/utils/tencent_cloud_chat_utils.dart';
import 'package:tencent_cloud_chat_message/tencent_cloud_chat_message_input/mobile/tencent_cloud_chat_message_camera.dart';

import '../../../generate/app_image_path.dart';
import '../../../services/user_service.dart';
import '../../../tencent_cloud/tencent_cloud_chat_utils_ex.dart';
import '../../../utils/color.dart';
import '../../../utils/dialog_utils.dart';
import '../../../utils/extension.dart';
import 'popup/chat_gift_bottom_sheet.dart';
import 'popup/chat_red_envelope_bottom_sheet.dart';

class _Operation {
  String icon;
  Function(BuildContext) onTap;
  String? badgeIcon;

  _Operation(this.icon, this.onTap, {this.badgeIcon});
}

class ChatInputOperationWidget extends StatefulWidget {
  final MessageInputBuilderMethods inputMethods;
  final MessageInputBuilderData inputData;

  const ChatInputOperationWidget({
    super.key,
    required this.inputMethods,
    required this.inputData,
  });

  @override
  State<ChatInputOperationWidget> createState() =>
      _ChatInputOperationWidgetState();
}

class _ChatInputOperationWidgetState extends State<ChatInputOperationWidget> {
  bool get _isGroup =>
      TencentCloudChatUtils.checkString(widget.inputData.groupID) != null;

  late final ops = [
    _Operation(
      AppImagePath.chat_input_op_gallery,
      (BuildContext context) => widget.inputMethods.sendMediaFromGallery(),
    ),
    _Operation(
        AppImagePath.chat_input_op_camera,
        (BuildContext context) =>
            TencentCloudChatMessageCamera.showCameraOptions(
              context: context,
              onSendImage: widget.inputMethods.sendImageMessage,
              onSendVideo: widget.inputMethods.sendVideoMessage,
            )),
    if (!_isGroup)
      _Operation(
        AppImagePath.chat_input_op_call,
        (BuildContext context) =>
            TencentCloudChatUtilsEx.startC2CVideoCallByUserID(
          widget.inputData.userID,
        ),
        badgeIcon: AppImagePath.chat_input_op_call_badge,
      ),
    if (!_isGroup)
      _Operation(
        AppImagePath.chat_input_op_gift,
        (BuildContext _) =>
            ChatGiftBottomSheet.user(widget.inputData.userID).show(),
      ),
    _Operation(AppImagePath.chat_input_op_hongbao, (BuildContext _) {
      ChatRedEnvelopeBottomSheet(widget.inputData).show();
    }),
  ];

  Widget _buildOperation(_Operation op) {
    Widget widget = Image.asset(
      op.icon,
      width: 41.w,
      height: 41.w,
    );
    if (op.badgeIcon != null) {
      widget = Stack(
        clipBehavior: Clip.none,
        children: [
          widget,
          Positioned(
            left: 20.w,
            top: -12.w,
            child: Image.asset(
              op.badgeIcon!,
              width: 35.w,
              height: 17.w,
            ),
          )
        ],
      );
    }
    return widget.onTap(() {
      final userService = Get.find<UserService>();
      if (!userService.isVip && !userService.isBlogger) {
        DialogUtils.showOpenVipDialog();
        return;
      }
      op.onTap(context);
    });
  }

  Widget _buildBody() => SingleChildScrollView(
        child: Column(
          spacing: 32.8.w,
          children: ops
              .slices(5)
              .map(
                (s) => Row(
                  spacing: 32.7.w,
                  children: s.map((e) => _buildOperation(e)).toList(),
                ),
              )
              .toList(),
        ),
      );

  @override
  Widget build(BuildContext context) => Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 18.w),
        // height: double.infinity,
        color: COLOR.white,
        child: _buildBody(),
      );
}
