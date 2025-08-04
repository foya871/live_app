import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/views/mine/buy_record/widget/video_cell.dart';

import '../../../components/no_more/no_data.dart';
import '../../../utils/utils.dart';
import 'my_home_logic.dart';
import 'my_home_state.dart';

/// 视频
class VideoView extends StatelessWidget{
  final MyHomeLogic logic = Get.put(MyHomeLogic());
  final MyHomeState state = Get.find<MyHomeLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Column(
        children: [
          if(isEmpty(state.dynamics))
            Container(
              margin: EdgeInsets.only(top: 50.h),
              child: const NoData(),
            ),
          ...state.videos.map((e) => VideoCell(model: e,)),
        ],
      );
    });
  }

}