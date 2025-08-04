import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/components/no_more/no_data.dart';
import 'package:live_app/utils/utils.dart';
import '../../planet/widget/dynamic_cell.dart';
import 'my_home_logic.dart';
import 'my_home_state.dart';

///动态
class DynamicView extends StatelessWidget {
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
          ...state.dynamics.map((e) => DynamicCell(e)),
        ],
      );
    });
  }
}
