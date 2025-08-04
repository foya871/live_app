import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/model/community/community_model.dart';
import 'package:live_app/routes/app_routes_jump.dart';
import 'package:live_app/utils/color.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/utils/utils.dart';
import 'package:live_app/views/community/list/community_picture_cell.dart';
import 'package:live_app/views/community/record/audio_player_screen.dart';
import 'package:live_app/views/community/list/community_bottom_cell.dart';
import 'package:live_app/views/community/list/community_top_cell.dart';

class CommunityCell extends StatelessWidget {
  const CommunityCell({
    super.key,
    required this.model,
    this.mp4Domain,
  });

  final CommunityModel model;
  final String? mp4Domain;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        CommunityTopCell(
          model: model,
        ),
        Text(
          model.title ?? '',
          style: TextStyle(
            color: COLOR.color_919192,
            fontSize: 14.w,
            fontWeight: FontWeight.w500,
          ),
        ).marginOnly(top: 12.w),
        CommunityPictureCell(
          model: model,
        ),
        if (model.audioUrl != '')
          AudioPlayerScreen(
            audioUrl: '$mp4Domain/${model.audioUrl}',
            second: '${model.audioPlayTime}s',
          ).marginOnly(top: 6.w),
        Text(
          Utils.dateAgo(model.checkAt ?? ''),
          style: TextStyle(
            color: COLOR.color_7e7e7e,
            fontSize: 10.w,
            fontWeight: FontWeight.w500,
          ),
        ).marginOnly(top: 6.w),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Wrap(
              spacing: 20.w,
              runSpacing: 0.w,
              children: model.topics != null
                  ? model.topics!.asMap().entries.map((e) {
                      return Text(
                        '#${e.value}',
                        style: TextStyle(
                          color: COLOR.color_27d4d0,
                          fontSize: 12.w,
                          fontWeight: FontWeight.w500,
                        ),
                      ).onOpaqueTap(() {
                        Get.toTopicDetail(topic: e.value);
                      });
                    }).toList()
                  : [],
            ),
            if (model.dynamicMark == 2)
              Image.asset(
                AppImagePath.community_pay,
                width: 35.w,
                height: 20.w,
              ).marginOnly(top: 10.w),
          ],
        ),
        CommunityBottomCell(
          model: model,
        ),
        Divider(
          color: COLOR.color_EFEFEF,
          thickness: 1.w,
          height: 0.w,
        ).marginOnly(top: 5.w, bottom: 20.w),
      ],
    ).marginOnly(left: 12.w, right: 12.w).onOpaqueTap(() {
      Get.toPostDetail(model.dynamicId ?? 0, []);
    });
  }
}
