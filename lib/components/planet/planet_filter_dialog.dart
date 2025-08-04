import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/assets/app_color.dart';
import 'package:screenshot/screenshot.dart';

import '../../http/api/api.dart';
import '../../model/planet/interest_type_model.dart';
import '../../utils/widget_utils.dart';

class PlanetFilterDialog extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => StatePlanetFilterDialog();
}

class StatePlanetFilterDialog extends State<PlanetFilterDialog> {
  var singleList = ["是", "否", "不限"];
  var multiList = RxList<InterestTypeModel>.empty(growable: true);
  var singleSelect = "".obs;
  var multiSelect = RxList<InterestTypeModel>.empty(growable: true);

  @override
  void initState() {
    getInterestType();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColor.white,
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(18.r), topRight: Radius.circular(18.r)),
      ),
      padding: EdgeInsets.only(bottom: GetPlatform.isIOS ? 20.h : 10.h),
      width: 1.sw,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 20.h,
          ),
          Center(
            child: Text(
              "筛选",
              style: TextStyle(fontSize: 16.w, color: AppColor.color_282828),
            ),
          ),
          SizedBox(
            height: 10.h,
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "是否露脸（单选）",
                      style: TextStyle(
                          fontSize: 14.w, color: AppColor.color_282828),
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    Obx(() {
                      return Wrap(
                        spacing: 14.w,
                        runSpacing: 14.h,
                        children: singleList
                            .map((item) => buildSelectItem(
                                item, singleSelect.value == item, true))
                            .toList(),
                      );
                    }),
                    SizedBox(
                      height: 28.h,
                    ),
                    Text(
                      "情趣类型（可多选）",
                      style: TextStyle(
                          fontSize: 14.w, color: AppColor.color_282828),
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    Obx(() {
                      return Wrap(
                        spacing: 14.w,
                        runSpacing: 14.h,
                        children: multiList
                            .map((item) => buildSelectItem(
                                item, multiSelect.contains(item), false))
                            .toList(),
                      );
                    }),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(
            height: 10.h,
          ),
          Center(
            child: WidgetUtils.buildButton("确定",
                width: 282.w,
                height: 38.h,
                fontSize: 14.w,
                textColor: AppColor.white,
                decoration: BoxDecoration(
                  color: AppColor.color_27d4d0,
                  borderRadius: BorderRadius.circular(20.r),
                ),
                onTap: () => Get.back(
                    result: PlanetFilterResult(
                        singleSelect: singleSelect.value,
                        multiSelect: multiSelect))),
          ),
        ],
      ),
    );
  }

  Widget buildSelectItem(dynamic item, bool select, bool isSingle) {
    return GestureDetector(
      onTap: () {
        if (isSingle) {
          singleSelect.value = item;
        } else if (multiSelect.contains(item)) {
          multiSelect.remove(item);
        } else {
          multiSelect.add(item);
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: select ? AppColor.color_24d4d0 : AppColor.color_ededed,
          borderRadius: BorderRadius.circular(15.r),
        ),
        padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 3.h),
        child: Text(
          item is String ? item : (item.interestTitle ?? ''),
          style: TextStyle(
              fontSize: 14.w,
              color: select ? AppColor.white : AppColor.color_282828),
        ),
      ),
    );
  }

  void getInterestType() {
    Api.getInterestType().then((result) {
      multiList.assignAll(result ?? []);
    });
  }
}

class PlanetFilterResult {
  String? singleSelect;
  List<InterestTypeModel>? multiSelect;

  PlanetFilterResult({this.singleSelect, this.multiSelect});

  bool? isShowFace() {
    if (singleSelect == "是") {
      return true;
    } else if (singleSelect == "否") {
      return false;
    } else {
      return null;
    }
  }

  List<String>? getInterestType() {
    return multiSelect?.map((e) => e.interestTitle ?? '').toList();
  }
}
