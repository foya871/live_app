import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/assets/styles.dart';
import 'package:live_app/components/image_view.dart';
import 'package:live_app/model/community/community_topic_model.dart';
import 'package:live_app/routes/app_routes_jump.dart';
import 'package:live_app/utils/color.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/utils/utils.dart';
import 'package:live_app/views/community/community_page_controller.dart';

class HotTopicCell extends StatelessWidget {
  HotTopicCell({
    super.key,
    required this.model,
  });

  final CommunityTopicModel model;
  final controller = Get.find<CommunityPageController>();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: (ScreenUtil().screenWidth - 44.w) / 2,
      height: 70.w,
      child: Row(
        children: <Widget>[
          ImageView(
            src: model.logo ?? '',
            width: 70.w,
            height: 70.w,
            borderRadius: Styles.borderRadius.m,
          ),
          Expanded(
            child: Align(
              alignment: Alignment.centerLeft,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Text(
                    '#${model.name}',
                    style: TextStyle(
                      color: COLOR.black,
                      fontSize: 14.w,
                    ),
                  ),
                  Text(
                    '${Utils.numFmt(model.fakeWatchTimes ?? 0)}次浏览',
                    style: TextStyle(
                      color: COLOR.color_b9b9b9,
                      fontSize: 12.w,
                    ),
                  ).marginOnly(top: 3.w),
                ],
              ).marginOnly(left: 5.w),
            ),
          ),
        ],
      ).onOpaqueTap(() {
        Get.toTopicDetail(topic: model.name ?? '');
      }),
    );
  }
}
