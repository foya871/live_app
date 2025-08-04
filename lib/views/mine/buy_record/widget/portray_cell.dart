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

///写真
class PortrayCell extends StatelessWidget {
  final DynamicModel item;
  const PortrayCell({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            ImageView(
              src: item.coverImg?.firstOrNull ?? "",
              width: double.infinity,
              height: 214.h,
              fit: BoxFit.cover,
              borderRadius: Styles.borderRaidus.m,
              axis: CoverImgAxis.horizontal,
            ),
            Positioned(
              right: 5.w,
              bottom: 5.w,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w),
                decoration: BoxDecoration(
                  color: Colors.black.withAlpha(80),
                  borderRadius: BorderRadius.all(Radius.circular(35)),
                ),
                child: Text(
                  "${item.imgNum ?? 0}P",
                  style: TextStyle(fontSize: 10.w, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
        SizedBox(
          height: 5.h,
        ),
        Text(
          item.title ?? "",
          style: TextStyle(fontSize: 14.w, color: COLOR.color_333333),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
