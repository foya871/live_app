import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../assets/styles.dart';
import '../../../../components/easy_button.dart';
import '../../../../components/popup/dialog/abstract_dialog.dart';
import '../../../../generate/app_image_path.dart';
import '../../../../routes/app_routes_jump.dart';
import '../../../../routes/routes.dart';
import '../../../../utils/color.dart';
import '../../../../utils/extension.dart';

class ChatNoPrivateDaiyNumDialog extends AbstractDialog {
  ChatNoPrivateDaiyNumDialog()
      : super(borderRadius: Styles.borderRadius.all(18.w));

  Widget _buildNewVert() => Image.asset(
        AppImagePath.chat_new_vert,
        width: 107.2.w,
        height: 81.4.w,
      );

  Widget _buildClose() => Image.asset(
        AppImagePath.chat_close_dialog,
        width: 10.5.w,
        height: 12.w,
      ).onTap(Get.back);

  Widget _buildTitle() => Text(
        '今日私信次数已经用完',
        style: TextStyle(
          color: COLOR.black,
          fontSize: 16.w,
          fontWeight: FontWeight.w500,
        ),
      );

  Widget _buildTips() {
    final headStyle = TextStyle(
        color: COLOR.color_27d4d0, fontSize: 14.w, fontWeight: FontWeight.w500);
    final tipStyle = TextStyle(color: COLOR.color_919192, fontSize: 14.w);
    return Column(
      spacing: 7.w,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('如何获取私聊信息条数?', style: headStyle),
        Text('1， 签到、做任务领免费聊天次数', style: tipStyle),
        Text('2， 开通/升级VIP等级每日享免费大量聊天条数', style: tipStyle),
        Text('3， 开通至尊VIP解锁每日无限聊天', style: tipStyle),
      ],
    );
  }

  Widget _buildOneBtn(String text, VoidCallback onTap, Color color) =>
      EasyButton(
        text,
        width: 120.w,
        height: 38.w,
        backgroundColor: color,
        borderRadius: Styles.borderRadius.all(19.w),
        onTap: onTap,
      );

  Widget _buildBtns() => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildOneBtn(
            '签到/做任务',
            () => Get.toNamed(Routes.checkIn),
            COLOR.color_27d4d0,
          ),
          _buildOneBtn(
            '开通VIP',
            () => Get.toVip(),
            COLOR.color_FF7E5D,
          )
        ],
      );

  Widget _buildContent() => Container(
        padding:
            EdgeInsets.only(left: 16.w, right: 16.w, top: 21.w, bottom: 25.w),
        decoration: BoxDecoration(
          color: COLOR.white,
          borderRadius: borderRadius,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: _buildClose(),
            ),
            _buildTitle(),
            22.verticalSpaceFromWidth,
            _buildTips(),
            48.verticalSpaceFromWidth,
            _buildBtns(),
          ],
        ),
      );

  @override
  Widget build() => Stack(
        clipBehavior: Clip.none,
        children: [
          _buildContent(),
          Positioned(left: -2.w, top: -38.w, child: _buildNewVert()),
        ],
      );
}
