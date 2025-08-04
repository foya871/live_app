

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/routes/app_routes_jump.dart';
import 'package:live_app/utils/extension.dart';

import '../../../assets/app_color.dart';
import '../../../components/image_view.dart';
import '../../../generate/app_image_path.dart';
import '../../../model/planet/dynamic_source_model.dart';
import '../../../utils/dialog_utils.dart';
import '../../../utils/utils.dart';

///推荐视频
class RecommendVideoCell extends StatelessWidget {
  DynamicSourceModel item;
  Function() onLike;
  RecommendVideoCell(this.item,this.onLike);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ()=> Get.toVideoDetail(item.videoId ?? 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 20.h,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 16.w,
                color: AppColor.color_EFEFEF,
                height: 1.h,
              ),
              SizedBox(
                width: 3.w,
              ),
              Text(
                "精选视频",
                style: TextStyle(fontSize: 12.w, color: AppColor.color_666666),
              ),
              SizedBox(
                width: 3.w,
              ),
              Container(
                width: 16.w,
                color: AppColor.color_EFEFEF,
                height: 1.h,
              ),
            ],
          ),
          SizedBox(
            height: 22.h,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: Text(
              item.title ?? '',
              style: TextStyle(fontSize: 20.w, color: AppColor.color_474747),
            ),
          ),
          SizedBox(
            height: 12.h,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: Text(
              "出品：${item.nickName ?? ''}",
              style: TextStyle(fontSize: 12.w, color: AppColor.color_919192),
            ),
          ),
          SizedBox(
            height: 20.h,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: Stack(
              alignment: Alignment.center,
              children: [
                ImageView(
                  src: isEmpty(item.coverImg) ? "" : item.coverImg!.first,
                  width: double.infinity,
                  height: 190.h,
                  borderRadius: BorderRadius.circular(8.w),
                ),
                GestureDetector(
                  child: Image.asset(
                    AppImagePath.planet_ic_video_play,
                    width: 46.w,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 20.h,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: onLike,
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 12.w),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(
                        item.like == true
                            ? AppImagePath.planet_ic_collected
                            : AppImagePath.planet_ic_collect,
                        width: 17.w,
                      ),
                      SizedBox(
                        width: 3.w,
                      ),
                      Text(
                        Utils.numFmt(item.fakeLikes ?? 0),
                        style: TextStyle(
                            fontSize: 12.w, color: AppColor.color_b9b9b9),
                      ),
                    ],
                  ),
                ),
              ),
              GestureDetector(
                onTap: () => DialogUtils.showPostCommentDialog(item.dynamicId ?? 0),
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 12.w),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(
                        AppImagePath.planet_ic_post_comment,
                        width: 17.w,
                      ),
                      SizedBox(
                        width: 3.w,
                      ),
                      Text(
                        "${item.commentNum ?? 0}",
                        style: TextStyle(
                            fontSize: 12.w, color: AppColor.color_b9b9b9),
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                margin: EdgeInsets.symmetric(horizontal: 12.w),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      AppImagePath.planet_ic_post_forward,
                      width: 17.w,
                    ),
                    SizedBox(
                      width: 3.w,
                    ),
                    Text(
                      "分享",
                      style: TextStyle(
                          fontSize: 12.w, color: AppColor.color_b9b9b9),
                    ),
                  ],
                ),
              ).onTap(() => Get.toShare()),
            ],
          ),
          SizedBox(
            height: 15.h,
          ),
          Container(
            color: AppColor.color_F7F7F7,
            height: 6.h,
            width: double.infinity,
          ),
        ],
      ),
    );
  }

}
