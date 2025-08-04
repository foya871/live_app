import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:live_app/routes/app_routes_jump.dart';
import 'package:live_app/utils/extension.dart';

import '../../../assets/app_color.dart';
import '../../../components/image_view.dart';
import '../../../model/planet/dynamic_model.dart';
import '../../../utils/utils.dart';

class DynamicCell extends StatelessWidget {
  final DynamicModel item;
  DynamicCell(this.item);

  @override
  Widget build(BuildContext context) {
    var imgs = List.empty(growable: true);
    item.contents?.forEach((value) {
      if (value.type == 1) {
        imgs.addAll(value.images ?? []);
      }
    });
    imgs = imgs.length > 4 ? imgs.sublist(0, 4) : imgs;
    return Container(
      margin: EdgeInsets.only(left: 12.w, right: 12.w, top: 12.h),
      child: Column(
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              item.title ?? '',
              style: TextStyle(fontSize: 12.w, color: AppColor.color_b4b5b9),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          SizedBox(
            height: 10.h,
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: Wrap(
              spacing: 4.w,
              runSpacing: 4.w,
              children: imgs
                      .asMap()
                      .entries
                      .map((e) => buildPictureItem(e.value,
                          length: e.key == 3 ? 4 : null))
                      .toList() ??
                  [],
            ),
          ),
          SizedBox(
            height: 10.h,
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              Utils.dateAgo(item.checkAt ?? ''),
              style: TextStyle(fontSize: 10.sp, color: AppColor.color_7e7e7e),
            ),
          ),
          SizedBox(
            height: 10.h,
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: Wrap(
              spacing: 14.w,
              runSpacing: 5.h,
              children: item.userTags
                      ?.map((e) => Text(
                            e,
                            style: TextStyle(
                                fontSize: 11.sp, color: AppColor.color_27d4d0),
                          ))
                      .toList() ??
                  [],
            ),
          ),
          SizedBox(
            height: 10.h,
          ),
          Divider(height: 1.h, color: AppColor.color_F0F0F0),
        ],
      ),
    ).onTap(() => Get.toPostDetail(item.dynamicId ?? 0, []));
  }

  Widget buildPictureItem(String e, {int? length}) {
    return Stack(
      children: [
        ImageView(
          src: e,
          width: 166.w,
          height: 98.h,
          borderRadius: BorderRadius.circular(4.r),
        ),
        Positioned(
          right: 5.w,
          bottom: 5.w,
          child: Visibility(
            visible: length != null,
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: 8.w,
              ),
              decoration: BoxDecoration(
                color: AppColor.black.withValues(alpha: 0.7),
                borderRadius: BorderRadius.circular(2.r),
              ),
              child: Text(
                "+$length",
                style: TextStyle(fontSize: 12.w, color: AppColor.white),
              ),
            ),
          ),
        )
      ],
    );
  }
}
