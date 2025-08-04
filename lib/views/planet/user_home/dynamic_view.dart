import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/components/image_view.dart';
import 'package:live_app/components/no_more/no_data.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/utils/utils.dart';
import 'package:live_app/utils/widget_utils.dart';
import 'package:live_app/views/planet/user_home/user_home_logic.dart';
import 'package:live_app/views/planet/user_home/user_home_state.dart';

import '../../../assets/app_color.dart';
import '../../../model/planet/dynamic_model.dart';
import '../widget/dynamic_cell.dart';

class DynamicView extends StatelessWidget {
  final UserHomeLogic logic = Get.put(UserHomeLogic());
  final UserHomeState state = Get.find<UserHomeLogic>().state;


  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Column(
        children: [
          if(isEmpty(state.list))
            Container(
              margin: EdgeInsets.only(top: 50.h),
              child: const NoData(),
            ),
          ...state.list.map((e) => DynamicCell(e)),
        ],
      );
    });
  }



}
