import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/components/ad_banner/ad_card_banner.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/routes/routes.dart';
import 'package:live_app/utils/color.dart';
import 'package:live_app/utils/enum.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/views/community/community_page_controller.dart';
import 'package:live_app/views/community/list/community_list_page.dart';
import 'package:live_app/views/community/topic/hot_topic_cell.dart';

class CommunityFeaturedPage extends GetView<CommunityPageController> {
  const CommunityFeaturedPage({super.key});

  _buildHead() {
    return Column(
      children: <Widget>[
        const AdCardBanner(address: AdPlaceNameEnum.INDEXBANNER),
        Stack(
          children: <Widget>[
            Container(
              width: double.infinity,
              height: 221.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.w),
                color: const Color(0xFFFFF3F3),
              ),
              child: const SizedBox.shrink(),
            ),
            SizedBox(
              width: controller.screenWidth.value,
              child: Column(
                children: <Widget>[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Image.asset(
                        AppImagePath.community_hot_topic_icon,
                        width: 83.w,
                        height: 20.w,
                      ),
                      Row(
                        children: <Widget>[
                          Text(
                            '更多话题',
                            style: TextStyle(
                              color: COLOR.black,
                              fontSize: 14.w,
                            ),
                          ),
                          Image.asset(
                            AppImagePath.community_arrow,
                            width: 16.w,
                            height: 16.w,
                          ),
                        ],
                      ).onOpaqueTap(() {
                        Get.toNamed(Routes.topicClassify);
                      }),
                    ],
                  ),
                  Obx(() {
                    return Wrap(
                      spacing: 0.w,
                      runSpacing: 6.w,
                      children: controller.topics.asMap().entries.map((e) {
                        return HotTopicCell(
                          model: e.value,
                        );
                      }).toList(),
                    ).marginOnly(top: 15.w);
                  }),
                ],
              ),
            ).marginOnly(left: 10.w, top: 12.w, right: 10.w),
          ],
        ).marginOnly(left: 12.w, top: 14.w, right: 12.w),
      ],
    ).sliver;
  }

  @override
  Widget build(BuildContext context) {
    return NestedScrollView(
      headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
        return <Widget>[
          _buildHead(),
        ];
      },
      body: const CommunityListPage(
        dataType: 1,
      ),
    );
  }
}
