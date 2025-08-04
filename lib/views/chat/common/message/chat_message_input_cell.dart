import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tencent_cloud_chat_common/components/components_definition/tencent_cloud_chat_component_builder_definitions.dart';
import 'package:tencent_cloud_chat_common/utils/tencent_cloud_chat_utils.dart';
import 'package:tencent_cloud_chat_plus/tencent_cloud_chat_plus.dart';

import '../../../../http/api/api.dart';
import '../../../../model/anchor/blogger_friends_info_model.dart';
import '../../../../services/user_service.dart';
import '../../../../tencent_cloud/tencent_cloud_chat_extenstion.dart';
import '../../../../utils/dialog_utils.dart';
import '../../../../utils/enum.dart';
import '../chat_private_daily_num_tile.dart';
import 'chat_message_input_mobile.dart';
import 'data/chat_free_pm_cache.dart';

class ChatMessageInputCell extends StatefulWidget {
  final MessageInputBuilderWidgets widgets;
  final MessageInputBuilderData data;
  final MessageInputBuilderMethods methods;

  const ChatMessageInputCell({
    super.key,
    required this.widgets,
    required this.data,
    required this.methods,
  });

  @override
  State<ChatMessageInputCell> createState() => _ChatMessageInputCellState();
}

class _ChatMessageInputCellState extends State<ChatMessageInputCell> {
  late final bool _isGroup;
  late final int userId;
  late Future<BloggerFriendsInfoModel?> _future;
  final sendButtonController =
      TencentCloudChatPlusWxStyleSendButtonController();
  final _cancelToken = CancelToken();

  @override
  void initState() {
    _isGroup = TencentCloudChatUtils.checkString(widget.data.groupID) != null;
    if (_isGroup) {
      userId = 0;
    } else {
      userId = widget.data.userID!.intUserId;
    }
    if (userId > 0) {
      _future = Api.getBloggerFriendsInfo(
        userId,
        retry: 3,
        cancelToken: _cancelToken,
      );
    } else {
      _future = Future.value(null);
    }
    super.initState();
  }

  @override
  void dispose() {
    _cancelToken.cancel();
    super.dispose();
  }

  Widget _buildRawInput() => ChatMessageInputMobile(
        inputData: widget.data,
        inputMethods: widget.methods,
      );

  Widget _buildCheckedInput({required bool free}) => Obx(
        () {
          final userService = Get.find<UserService>();
          final serverDisable = userService.serverSayCheckPrivateMessage.value;
          final costType = userService.checkPrivateChatCost(free: free);
          final disable = costType == ChatSendMsgCostType.fail || serverDisable;

          if (!disable) return _buildRawInput();
          return InkWell(
            onTap: () => userService.isVip
                ? DialogUtils.showGoldNotEnoughDialog()
                : DialogUtils.showOpenVipDialog(),
            child: AbsorbPointer(child: _buildRawInput()),
          );
        },
      );

  Widget _buildAbsorbedInput(String text) => Column(
        children: [
          ChatPrivateDailyNumTile.text(text: text),
          AbsorbPointer(child: _buildRawInput()),
        ],
      );

  @override
  Widget build(BuildContext context) {
    // 群聊不受限制
    if (_isGroup) return _buildRawInput();
    // 私聊
    return FutureBuilder(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return _buildAbsorbedInput('数据加载中...');
        }
        final data = snapshot.data;

        if (data == null) {
          return _buildAbsorbedInput('数据加载错误...');
        }
        if (!data.needPay) {
          ChatFreePmCache.add(widget.data.userID);
        }
        return _buildCheckedInput(free: !data.needPay);
        // return Column(
        //   children: [
        //     // ChatPrivateDailyNumTile.check(free: !data.needPay),
        //     _buildCheckedInput(free: !data.needPay),
        //   ],
        // );
      },
    );
  }
}
