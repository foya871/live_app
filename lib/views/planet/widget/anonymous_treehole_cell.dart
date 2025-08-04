import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/routes/app_routes_jump.dart';

import '../../../assets/app_color.dart';
import '../../../components/image_view.dart';
import '../../../generate/app_image_path.dart';
import '../../../model/planet/dynamic_model.dart';
import '../../../utils/utils.dart';

///匿名树洞
class AnonymousTreeholeCell extends StatelessWidget {
  DynamicModel item;
  bool? whiteSkin;
  AnonymousTreeholeCell(this.item, {this.whiteSkin});

  bool get _whiteSkin => whiteSkin == true;
  @override
  Widget build(BuildContext context) {
    var imgs = List.empty(growable: true);
    item.contents?.forEach((value) {
      if (value.type == 1) {
        imgs.addAll(value.images ?? []);
      }
    });
    imgs = imgs.length > 3 ? imgs.sublist(0, 3) : imgs;
    return Container(
      decoration: _whiteSkin
          ? null
          : BoxDecoration(
              color: AppColor.color_282d35,
              borderRadius: BorderRadius.circular(6.r),
            ),
      margin: EdgeInsets.only(left: 12.w, right: 12.w, bottom: 10.h),
      padding: EdgeInsets.all(8.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item.title ?? '',
            style: TextStyle(fontSize: 12.sp, color: AppColor.color_b4b5b9),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(
            height: 10.h,
          ),
          Row(
            spacing: 7.w,
            children: imgs.map((img) {
                  return ImageView(
                    src: img,
                    borderRadius: BorderRadius.circular(8.w),
                    width: 102.w,
                    height: 102.w,
                  );
                }).toList() ??
                [],
          ),
          SizedBox(
            height: 20.h,
          ),
          Row(
            children: [
              Text(
                Utils.dateAgo(item.checkAt ?? ''),
                style: TextStyle(fontSize: 10.sp, color: AppColor.color_7e7e7e),
              ),
              Spacer(),
              GestureDetector(
                child: Row(
                  children: [
                    Image.asset(
                      item.like == true
                          ? AppImagePath.planet_ic_collected
                          : AppImagePath.planet_ic_collect,
                      width: 14.w,
                      height: 14.w,
                    ),
                    SizedBox(
                      width: 3.w,
                    ),
                    Text(
                      Utils.numFmt(item.fakeLikes ?? 0),
                      style: TextStyle(
                          fontSize: 12.sp, color: AppColor.color_b9b9b9),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: 20.w,
              ),
              GestureDetector(
                child: Row(
                  children: [
                    Image.asset(
                      AppImagePath.planet_ic_comment,
                      width: 14.w,
                      height: 14.w,
                    ),
                    SizedBox(
                      width: 3.w,
                    ),
                    Text(
                      Utils.numFmt(item.commentNum ?? 0),
                      style: TextStyle(
                          fontSize: 12.sp, color: AppColor.color_b9b9b9),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(
            height: 10.h,
          ),
        ],
      ),
    );
  }
}
