import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../services/user_service.dart';
import '../../../utils/color.dart';
import '../../../utils/enum.dart';
import '../../../utils/extension.dart';

class ChatPrivateDailyNumTile extends StatelessWidget {
  final bool free;
  final String? text;
  const ChatPrivateDailyNumTile.text({super.key, required this.text})
      : free = false;
  const ChatPrivateDailyNumTile.check({super.key, required this.free})
      : text = null;

  Widget _buildTile(String tips) => Container(
        padding: EdgeInsets.symmetric(vertical: 3.w),
        color: COLOR.color_E9FEFE,
        alignment: Alignment.center,
        child: Text(
          tips,
          style: TextStyle(color: COLOR.color_27d4d0, fontSize: 12.w),
        ),
      );

  @override
  Widget build(BuildContext context) {
    if (text != null) return _buildTile(text!);
    return Obx(
      () {
        final userService = Get.find<UserService>();
        final costType = userService.checkPrivateChatCost(free: free);
        final tips = switch (costType) {
          ChatSendMsgCostType.dailyNum =>
            '今日剩余私信次数：${userService.user.privateChatDailyNum ?? 0}',
          ChatSendMsgCostType.num =>
            '剩余私信次数：${userService.user.privateChatNum ?? 0}',
          ChatSendMsgCostType.diamond =>
            '剩余钻石：${userService.assets.diamond!.toStringAsShort()}',
          ChatSendMsgCostType.gold =>
            '剩余金币：${userService.assets.gold!.toStringAsShort()}',
          ChatSendMsgCostType.fail => '今日剩余私信次数：0',
          ChatSendMsgCostType.free => '',
        };
        if (tips.isEmpty) return const SizedBox.shrink();
        return _buildTile(tips);
      },
    );
  }
}
