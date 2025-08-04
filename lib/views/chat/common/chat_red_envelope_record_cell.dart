import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/utils/extension.dart';

import '../../../model/chat/chat_models.dart';
import '../../../services/user_service.dart';
import '../../../utils/color.dart';
import '../../../utils/enum.dart';
import '../../../utils/utils.dart';

class ChatRedEnvelopeRecordCell extends StatelessWidget {
  final RedEnvelopeModel model;
  final bool isSend; // 发出、收到
  const ChatRedEnvelopeRecordCell(this.model,
      {super.key, required this.isSend});

  int get userId => Get.find<UserService>().user.userId ?? 0;

  Widget _buildName() {
    String text = '';
    if (model.redType == ChatRedEnvelopeTypeEnum.user) {
      text = '普通红包';
    } else if (model.redType == ChatRedEnvelopeTypeEnum.group) {
      if (model.receiveType == ChatRedEnvelopeGroupRecvTypeEnum.owner) {
        text = '群主专属红包';
      } else {
        text = '群成员红包';
      }
    }
    return Text(
      text,
      style: TextStyle(
        color: COLOR.color_B0B0B0,
        fontSize: 15.w,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  Widget _buildTime() => Text(
        Utils.dateFmt(
          isSend
              ? model.createdAt
              : (model.getUserInfo(userId)?.createdAt ?? ''),
          ['yyyy', '-', 'mm', '-', 'dd', ' ', 'HH', ':', 'nn'],
        ),
        style: TextStyle(
          color: COLOR.color_B0B0B0,
          fontSize: 12.w,
        ),
      );

  Widget _buildGold() => Text(
        '${(isSend ? model.gold : (model.getUserInfo(userId)?.gold ?? .0)).toStringAsFixed(2)} 金币',
        style: TextStyle(
          color: COLOR.color_FFBD78,
          fontSize: 15.w,
          fontWeight: FontWeight.w500,
        ),
      );

  Widget _buildRecvNum() => Text(
        '${model.receivedNum}/${model.redEnvelopeNum} 个',
        style: TextStyle(color: COLOR.color_B0B0B0, fontSize: 12.w),
      );

  Widget _buildLeft() => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildName(),
          10.verticalSpaceFromWidth,
          _buildTime(),
        ],
      );

  Widget _buildRight() => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildGold(),
          10.verticalSpaceFromWidth,
          _buildRecvNum(),
        ],
      );

  @override
  Widget build(BuildContext context) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildLeft(),
          _buildRight(),
        ],
      ).marginVertical(12.w);
}
