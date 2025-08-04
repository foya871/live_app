import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/assets/app_color.dart';
import 'package:live_app/components/app_bg_view.dart';
import 'package:live_app/model/anchor/anchor_info_model.dart';
import 'package:live_app/routes/app_routes_jump.dart';

import '../../components/image_view.dart';
import '../../components/text_view.dart';
import '../../generate/app_image_path.dart';

///主播cell 竖版的
class HostItemCell extends StatelessWidget {
  final AnchorInfoModel item;
  final double? height;
  final bool isShowPrice;

  HostItemCell({super.key, required this.item, this.isShowPrice = false})
      : height = 246.w;

  Widget _buildCover() {
    return ImageView(
      src: item.coverImg ?? '',
      vertical: true,
      width: double.infinity,
      height: double.infinity,
      borderRadius: BorderRadius.circular(12.w),
    );
  }

  Widget _buildAuth() {
    return Positioned(
        child: Image.asset(
      AppImagePath.recommend_auth,
      width: 62.w,
      height: 20.w,
    ));
  }

  Widget _buildStatuCircle() {
    return Container(
      width: 8.w,
      height: 8.w,
      decoration: BoxDecoration(
          color: item.onLine
              ? Colors.green
              : item.offLine
                  ? Colors.grey
                  : Colors.red,
          borderRadius: BorderRadius.circular(4.w)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final itemW = (Get.width - 14.w * 2 - 10.w) / 2.0 - 12.w;
    return AppBgView(
      width: double.infinity,
      height: height,
      radius: 12.w,
      onTap: () => Get.toUserMainHome(item.userId ?? 0),
      child: Stack(
        children: [
          _buildCover(),
          if (item.auth) _buildAuth(),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            height: 46.w,
            child: AppBgView(
              imagePath: AppImagePath.recommend_bg_linear,
              padding: EdgeInsets.symmetric(horizontal: 6.w),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            SizedBox(
                              width: itemW - 72.w - 3.w - 10.w,
                              child: TextView(
                                text: item.nickName ?? '',
                                color: Colors.white,
                                fontSize: 12.w,
                                fontWeight: FontWeight.bold,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            SizedBox(width: 3.w),
                            _buildStatuCircle(),
                          ],
                        ),
                        TextView(
                          textAlign: TextAlign.left,
                          text: '${item.age ?? ''}岁/${item.job ?? ''}',
                          color: Colors.white,
                          fontSize: 12.w,
                          fontWeight: FontWeight.bold,
                          overflow: TextOverflow.ellipsis,
                        )
                      ],
                    ),
                  ),
                  SizedBox(width: 5.w),
                  Image.asset(
                      item.chating
                          ? AppImagePath.recommend_chating
                          : AppImagePath.recommend_online,
                      fit: BoxFit.fill,
                      width: 67.w,
                      height: 21.w)
                ],
              ),
            ),
          ),
          if (isShowPrice)
            Positioned(
              top: 0,
              right: 0,
              child: _buildPrice(),
            ),
        ],
      ),
    );
  }

  _buildPrice() {
    return AppBgView(
      height: 20.w,
      borderRadius: BorderRadius.only(
        topRight: Radius.circular(12.w),
        bottomLeft: Radius.circular(12.w),
      ),
      backgroundColor: AppColor.black,
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: TextView(
        text: '${item.unitPrice ?? 0}金币/分钟',
        color: AppColor.color_27d4d0,
        fontSize: 12.w,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}
