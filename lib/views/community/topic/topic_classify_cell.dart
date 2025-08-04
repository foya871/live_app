import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/components/circle_image.dart';
import 'package:live_app/model/community/community_topic_model.dart';
import 'package:live_app/routes/app_routes_jump.dart';
import 'package:live_app/utils/color.dart';
import 'package:live_app/utils/extension.dart';

class TopicClassifyCell extends StatelessWidget {
  const TopicClassifyCell({
    super.key,
    required this.model,
  });

  final CommunityTopicModel model;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 70.w,
      decoration: BoxDecoration(
        color: COLOR.color_f4f4f4,
        borderRadius: BorderRadius.circular(8.w),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          CircleImage.network(
            model.logo ?? '',
            size: 58.w,
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Text(
                    '#${model.name}#',
                    style: TextStyle(
                      color: COLOR.black,
                      fontSize: 14.w,
                    ),
                  ),
                ],
              ),
              Text(
                '2.8w次浏览·2912 人参与',
                style: TextStyle(
                  color: COLOR.color_b9b9b9,
                  fontSize: 12.w,
                ),
              ).marginOnly(top: 3.w),
            ],
          ).marginOnly(left: 15.w),
        ],
      ).marginOnly(left: 6.w, right: 6.w),
    ).marginOnly(left: 12.w, right: 12.w, bottom: 12.w).onOpaqueTap(() {
      Get.toTopicDetail(topic: model.name ?? '');
    });
  }
}
