import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/routes/app_routes_jump.dart';
import 'package:live_app/utils/extension.dart';

import '../../../assets/app_color.dart';
import '../../../components/image_view.dart';
import '../../../generate/app_image_path.dart';
import '../../../model/planet/dynamic_model.dart';
import '../../../utils/utils.dart';

///把妹三千
class PostCell extends StatelessWidget {
  final DynamicModel item;
  PostCell(this.item);

  @override
  Widget build(BuildContext context) {
    var cover = isEmpty(item.coverImg) ? "" : item.coverImg!.first;
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
      child: Row(
        children: [
          ImageView(
            src: cover,
            width: 136.w,
            height: 90.h,
            borderRadius: BorderRadius.circular(8.r),
          ),
          SizedBox(width: 8.w),
          Expanded(
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    item.title ?? '',
                    style:
                        TextStyle(fontSize: 12.w, color: AppColor.color_919192),
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(
                  height: 15.h,
                ),
                Row(
                  children: [
                    Container(),
                    const Spacer(),
                    Image.asset(
                      AppImagePath.planet_ic_fire_white,
                      width: 10.w,
                    ),
                    SizedBox(
                      width: 3.w,
                    ),
                    Text(
                      Utils.numFmt(item.fakeWatchTimes ?? 0),
                      style: TextStyle(
                          fontSize: 12.w, color: AppColor.color_27d4d0),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
