import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tencent_cloud_chat_common/tencent_cloud_chat.dart';
import 'package:tencent_cloud_chat_common/utils/tencent_cloud_chat_utils.dart';

import '../../../assets/styles.dart';
import '../../../components/circle_image.dart';
import '../../../components/easy_button.dart';
import '../../../model/anchor/query_fans_group_member_resp.dart';
import '../../../routes/app_routes_jump.dart';
import '../../../utils/color.dart';
import '../../../utils/enum.dart';
import '../../../utils/utils.dart';
import 'chat_online_dot.dart';
import 'chat_vip_type_flag.dart';

class ChatGroupMemberTile extends StatelessWidget {
  final QueryFansGroupMemberResp model;
  final V2TimGroupMemberFullInfo? info;

  const ChatGroupMemberTile({required this.model, this.info, super.key});

  Widget _buildAvatar() => Stack(
        children: [
          CircleImage.network(
            model.logo,
            size: 40.w,
          ),
          Positioned(
            right: 0,
            bottom: 10.w,
            child: ChatOnlineDot(info?.isOnline),
          )
        ],
      );

  String get nickName {
    if (TencentCloudChatUtils.checkString(info?.friendRemark) != null) {
      return info!.friendRemark!;
    }
    if (TencentCloudChatUtils.checkString(info?.nickName) != null) {
      return info!.nickName!;
    }
    return model.nickName;
  }

  String get ticketDesc =>
      '${FansTicketTypeEnum.ticketName(model.ticketType, typePrefix: false)} ${Utils.dateFmt(model.expiredTime)} ${model.isExpired ? '已' : ''}到期';

  Widget _buildProfile() => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                nickName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: model.isExpired ? COLOR.color_B0B0B0 : COLOR.black,
                  fontSize: 15.w,
                  fontWeight: FontWeight.w500,
                ),
              ),
              4.horizontalSpace,
              ChatVipTypeFlag(vipType: model.vipType, expired: model.isExpired),
            ],
          ),
          Text(
            ticketDesc,
            style: TextStyle(
              color: model.isExpired ? COLOR.color_B0B0B0 : COLOR.black,
              fontSize: 12.w,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      );

  Widget _buildBtn() => EasyButton(
        '撩Ta续费',
        textStyle: TextStyle(
          color: COLOR.white,
          fontSize: 12.w,
        ),
        width: 66.w,
        height: 22.w,
        borderRadius: Styles.borderRadius.all(10.w),
        enableLoading: false,
        backgroundColor: COLOR.chatPrimary,
        onTap: () => Get.toChatPrivateMessage(model.userId),
      );

  @override
  Widget build(BuildContext context) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              children: [
                _buildAvatar(),
                6.horizontalSpace,
                _buildProfile(),
              ],
            ),
          ),
          10.horizontalSpace,
          _buildBtn(),
        ],
      );
}
