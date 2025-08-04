import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../components/circle_image.dart';
import '../../../generate/app_image_path.dart';
import '../../../model/chat/chat_models.dart';
import '../../../routes/app_routes_jump.dart';
import '../../../utils/color.dart';
import '../../../utils/enum.dart';
import '../../../utils/extension.dart';
import '../../../utils/utils.dart';

// 一个红包的领取明细
class ChatRedEnvelopeInfoCell extends StatelessWidget {
  final ChatRedEnvelopeType redType;
  final ReceiveRedEnvelopInfoModel model;

  const ChatRedEnvelopeInfoCell(this.model, {super.key, required this.redType});

  Widget _buildAvatar() => CircleImage.network(
        model.avatar,
        size: 40.w,
        onTap: () => Get.toUserMainHome(model.userId),
      );

  Widget _buildName() => Text(
        model.nickName,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: COLOR.color_B0B0B0,
          fontSize: 15.w,
          fontWeight: FontWeight.w500,
        ),
      );

  Widget _buildRecvAt() => Text(
        Utils.dateFmt(model.createdAt, ['HH', ':', 'nn']),
        style: TextStyle(
          color: COLOR.color_B0B0B0,
          fontSize: 15.w,
        ),
      );

  Widget _buildInfo() => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildName(),
          _buildRecvAt(),
        ],
      );

  Widget _buildRecvGold() => Text(
        '${model.gold.toStringAsFixed(2)} 金币',
        style: TextStyle(
          color: COLOR.color_FFBD78,
          fontSize: 16.w,
          fontWeight: FontWeight.w600,
        ),
      );

  Widget _buildLucky() => Row(
        children: [
          Image.asset(
            AppImagePath.chat_red_envelope_lucky,
            width: 9.w,
            height: 9.8.w,
          ),
          2.horizontalSpace,
          Text(
            '手气最佳',
            style: TextStyle(color: COLOR.color_f75159, fontSize: 10.w),
          ),
        ],
      );

  @override
  Widget build(BuildContext context) => Row(
        children: [
          Expanded(
            child: Row(
              children: [
                _buildAvatar(),
                6.horizontalSpace,
                _buildInfo(),
              ],
            ),
          ),
          15.horizontalSpace,
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildRecvGold(),
              if (model.isLucky && redType == ChatRedEnvelopeTypeEnum.group)
                _buildLucky(),
            ],
          )
        ],
      ).marginVertical(12.w);
}
