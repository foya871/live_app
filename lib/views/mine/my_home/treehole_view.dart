import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/components/image_view.dart';
import 'package:live_app/components/no_more/no_data.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/routes/app_routes_jump.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/utils/utils.dart';
import 'package:live_app/utils/widget_utils.dart';
import 'package:live_app/views/planet/user_home/user_home_logic.dart';
import 'package:live_app/views/planet/user_home/user_home_state.dart';
import 'package:live_app/views/planet/widget/treehole_cell.dart';

import '../../../assets/app_color.dart';
import '../../../model/planet/dynamic_model.dart';
import 'my_home_logic.dart';
import 'my_home_state.dart';

///树洞
class TreeholeView extends StatelessWidget {
  final MyHomeLogic logic = Get.put(MyHomeLogic());
  final MyHomeState state = Get.find<MyHomeLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Column(
        children: [
          if (isEmpty(state.dynamics))
            Container(
              margin: EdgeInsets.only(top: 50.h),
              child: const NoData(),
            ),
          ...state.dynamics.map((e) {
            return TreeholeCell(e).onOpaqueTap(() {
              Get.toPostDetail(
                e.dynamicId ?? 0,
                state.dynamics
                    .map((element) => element.dynamicId ?? 0)
                    .toList(),
              );
            });
          }),
        ],
      );
    });
  }
}
