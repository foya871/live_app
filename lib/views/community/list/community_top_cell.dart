import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/components/circle_image.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/http/api/api.dart';
import 'package:live_app/model/community/community_model.dart';
import 'package:live_app/routes/app_routes_jump.dart';
import 'package:live_app/utils/color.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/views/community/list/vip_resource.dart';

class CommunityTopCell extends StatefulWidget {
  const CommunityTopCell({
    super.key,
    required this.model,
  });

  final CommunityModel model;

  @override
  State createState() => _CommunityTopCellState();
}

class _CommunityTopCellState extends State<CommunityTopCell> {
  Future communityAttention(int toUserId, bool isAttention) async {
    final resp = await Api.communityAttention(
      toUserId: toUserId,
      isAttention: isAttention,
    );
    if (resp) {
      setState(() {
        widget.model.attention = !isAttention;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Row(
          children: <Widget>[
            Stack(
              alignment: Alignment.bottomRight,
              children: <Widget>[
                CircleImage.network(
                  widget.model.logo ?? '',
                  size: 40.w,
                ).onOpaqueTap(() {
                  Get.toUserMainHome(widget.model.userId ?? 0);
                }),
                Image.asset(
                  AppImagePath.community_avatar_icon,
                  width: 10.w,
                  height: 10.w,
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Text(
                      widget.model.nickName ?? '',
                      style: TextStyle(
                        color: COLOR.black,
                        fontSize: 12.w,
                      ),
                    ),
                    if (widget.model.dynamicType != 4 &&
                        widget.model.vipType! > 0)
                      Image.asset(
                        VipResource.getVipRes(widget.model.vipType ?? 0),
                        width: 38.w,
                        height: 17.w,
                      ).marginOnly(left: 5.w),
                  ],
                ),
                Wrap(
                  children: widget.model.userTags != null
                      ? widget.model.userTags!.asMap().entries.map((e) {
                          return Text(
                            e.key != widget.model.userTags!.length - 1
                                ? e.value
                                : '${e.value}/',
                            style: TextStyle(
                              color: COLOR.color_f75159,
                              fontSize: 10.w,
                            ),
                          ).onOpaqueTap(() {
                            Get.toUserMainHome(widget.model.userId ?? 0);
                          });
                        }).toList()
                      : [],
                ).marginOnly(top: 5.w),
              ],
            ).marginOnly(left: 5.w),
          ],
        ),
        Row(
          children: <Widget>[
            Image.asset(
              AppImagePath.community_chat,
              width: 62.w,
              height: 22.w,
            ).onOpaqueTap(() {
              Get.toChatPrivateMessage(widget.model.userId ?? 0);
            }),
            if (widget.model.attention != true)
              Image.asset(
                widget.model.attention == true
                    ? AppImagePath.community_attention
                    : AppImagePath.community_attention_no,
                width: 50.w,
                height: 22.w,
              ).marginOnly(left: 10.w).onOpaqueTap(() {
                communityAttention(
                    widget.model.userId ?? 0, widget.model.attention ?? false);
              }),
          ],
        ),
      ],
    );
  }
}
