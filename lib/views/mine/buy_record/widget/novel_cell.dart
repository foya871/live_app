import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/assets/styles.dart';
import 'package:live_app/components/image_view.dart';
import 'package:live_app/model/axis_cover.dart';
import 'package:live_app/model/planet/dynamic_model.dart';
import 'package:live_app/routes/app_routes_jump.dart';
import 'package:live_app/utils/color.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/views/mine/buy_record/buy_mine_record_page.dart';

///小说
class NovelCell extends StatelessWidget {
  final DynamicModel item;
  const NovelCell({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ImageView(
          src: item.coverImg?.first ?? "",
          width: double.infinity,
          height: 142.w,
          fit: BoxFit.cover,
          borderRadius: Styles.borderRaidus.m,
          axis: CoverImgAxis.horizontal,
        ),
        SizedBox(
          height: 5.h,
        ),
        Text(
          item.title ?? "",
          style: TextStyle(fontSize: 14.w, color: COLOR.color_333333),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
