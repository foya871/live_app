import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/assets/app_color.dart';
import 'package:live_app/components/circle_image.dart';
import 'package:live_app/routes/app_routes_jump.dart';
import 'package:live_app/utils/color.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/utils/widget_utils.dart';

import '../../../../components/diolog/dialog.dart';
import '../../../../model/mine/fans_group_model.dart';
import '../../../../utils/dialog_utils.dart';

///粉丝团
class FansGroupCell extends StatefulWidget {
  final FansGroupModel model;

  const FansGroupCell({super.key, required this.model});

  @override
  State<FansGroupCell> createState() => _FansGroupCellState();
}

class _FansGroupCellState extends State<FansGroupCell> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleImage.network(
          widget.model.groupAvatar ?? '',
          size: 40.w,
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Text(
                    widget.model.groupName ?? '',
                    style: TextStyle(
                      color: COLOR.black,
                      fontSize: 12.w,
                    ),
                  ),
                ],
              ),
              Text(
                "粉丝人数: ${widget.model.fansGroupNum ?? 0}",
                style: TextStyle(
                  color: COLOR.color_919192,
                  fontSize: 12.w,
                ),
              ).marginOnly(top: 5.w),
            ],
          ).marginOnly(left: 5.w),
        ),
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            WidgetUtils.buildButton(
                widget.model.expired == true ? "继续开通" : "续费",
                textColor: AppColor.white,
                width: 66.w,
                height: 22.h,
                fontSize: 12.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15.r),
                  color: AppColor.color_27d4d0,
                ),
                onTap: () => openFansGroup()),
            Text(
              widget.model.expired!
                  ? "已经期"
                  : "${widget.model.expiredTime.toString().substring(0, 10)?? 0}到期",
              style: TextStyle(fontSize: 12.sp, color: AppColor.color_B0B0B0),
            ),
          ],
        ),
      ],
    ).onOpaqueTap(
        () => Get.toChatGroupMessage(widget.model.tencentGroupId ?? ''));
  }

  void openFansGroup() {
    DialogUtils.showFansJoinDialog(widget.model.userId ?? 0).then((result) {
      if (result == true) {
        showAlertDialog(context,
            title: "恭喜您加入${widget.model.groupName ?? 0}成功",
            leftText: "看更多",
            rightText: "查看专属群聊", onRightButton: () {
          /// todo 跳转到专属群聊页面
        });
      }
    });
  }
}
