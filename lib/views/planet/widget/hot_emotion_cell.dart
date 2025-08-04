
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../assets/app_color.dart';
import '../../../components/image_view.dart';
import '../../../generate/app_image_path.dart';
import '../../../model/planet/emoji_model.dart';
import '../../../routes/routes.dart';

///热门表情包
class HotEmotionCell extends StatelessWidget {
  EmojiModel item;
  HotEmotionCell(this.item);

  @override
  Widget build(BuildContext context) {
    var urls = (item.previewUrl?.length ?? 0) >= 2
        ? item.previewUrl!.sublist(0, 2)
        : item.previewUrl;
    return GestureDetector(
      onTap: ()=> Get.toNamed(Routes.emote_detail, arguments: item.id),
      child: Container(
        decoration: BoxDecoration(
          color: AppColor.color_282d35,
          borderRadius: BorderRadius.circular(16.w),
        ),
        padding: EdgeInsets.all(8.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: urls?.map((image) {
                return ImageView(
                  src: image,
                  borderRadius: BorderRadius.circular(8.w),
                  width: 64.w,
                  height: 64.w,
                );
              }).toList() ??
                  [],
            ),
            SizedBox(
              height: 8.h,
            ),
            Row(
              children: [
                Expanded(
                  child: Text(
                    item.title ?? '',
                    style: TextStyle(
                        fontSize: 12.sp, color: AppColor.color_b4b5b9),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Icon(
                  Icons.play_arrow_rounded,
                  color: AppColor.color_DBDBDB,
                  size: 15.w,
                ),
              ],
            ),
            SizedBox(
              height: 8.h,
            ),
            Container(
              decoration: BoxDecoration(
                color: AppColor.color_20252c,
                borderRadius: BorderRadius.circular(10.w),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    AppImagePath.planet_ic_fire,
                    width: 17.w,
                    height: 17.w,
                  ),
                  SizedBox(
                    width: 3.w,
                  ),
                  Text(
                    "${item.fakeHotNum ?? 0}",
                    style: TextStyle(
                        fontSize: 12.sp, color: AppColor.color_bababa),
                  ),
                  SizedBox(
                    width: 10.w,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }


}
