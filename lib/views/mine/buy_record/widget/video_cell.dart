import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/assets/app_color.dart';
import 'package:live_app/components/image_view.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/routes/app_routes_jump.dart';
import 'package:live_app/utils/utils.dart';

import '../../../../model/video_base_model.dart';

///视频列表
class VideoCell extends StatefulWidget {
  final VideoBaseModel model;
  const VideoCell({super.key, required this.model});

  @override
  State<VideoCell> createState() => _VideoCellState();
}

class _VideoCellState extends State<VideoCell> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Get.toVideoDetail(widget.model.videoId ?? 0),
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ImageView(
              src: widget.model.hCover,
              width: 136.w,
              height: 90.h,
              defaultPlace: AppImagePath.planet_ic_mzt,
              borderRadius: BorderRadius.circular(8.r),
            ),
            SizedBox(width: 8.w),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    widget.model.title ?? '',
                    style:
                        TextStyle(fontSize: 12.w, color: AppColor.color_919192),
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(
                    height: 15.h,
                  ),
                  Row(
                    children: [
                      Text(
                        Utils.secondsToTime(widget.model.playTime),
                        style: TextStyle(
                            fontSize: 12.w, color: AppColor.color_919192),
                      ),
                      Spacer(),
                      SizedBox(
                        width: 3.w,
                      ),
                      Text(
                        "${Utils.numFmt(widget.model.fakeWatchNum ?? 0)}人看过",
                        style: TextStyle(
                            fontSize: 12.w, color: AppColor.color_919192),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
