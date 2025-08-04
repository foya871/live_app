import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/routes/app_routes_jump.dart';

import '../../../assets/app_color.dart';
import '../../../components/image_view.dart';
import '../../../model/planet/random_blogger_model.dart';
import '../../../utils/utils.dart';

///星球用户
class PlanetUserCell extends StatelessWidget {
  RandoBloggerModel item;
  PlanetUserCell(this.item);

  @override
  Widget build(BuildContext context) {
    return Opacity(
        opacity: item.onlineStats == 2 ? 1 : 0.5,
        child: GestureDetector(
          onTap: () => Get.toUserMainHome(item.userId ?? 0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                item.nickName ?? '',
                style: TextStyle(
                    fontSize: 8.sp,
                    color: item.onlineStats == 2
                        ? AppColor.color_48d066
                        : AppColor.color_c2c2c2),
              ),
              SizedBox(
                height: 2.h,
              ),
              ImageView(
                src: kIsWeb
                    ? AppImagePath.app_default_placeholder
                    : item.logo ?? '',
                width: 10.w,
                height: 10.w,
                borderRadius: BorderRadius.circular(5.w),
              ),
              SizedBox(
                height: 2.h,
              ),
              Visibility(
                visible: notEmpty(item.interestType),
                child: Container(
                  decoration: BoxDecoration(
                    color: item.onlineStats == 2
                        ? AppColor.color_48d066
                        : AppColor.color_c2c2c2.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(7.w),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
                  child: Text(
                    isEmpty(item.interestType) ? "" : item.interestType!.first,
                    style: TextStyle(
                        fontSize: 7.sp,
                        color: item.onlineStats == 2
                            ? AppColor.color_48d066
                            : AppColor.color_c2c2c2),
                  ),
                ),
              ),
            ],
          ),
        ));
  }
}
