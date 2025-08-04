import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/assets/app_color.dart';
import 'package:live_app/components/app_bg_view.dart';
import 'package:live_app/components/text_view.dart';
import 'package:live_app/utils/extension.dart';

class UserTagPage extends StatefulWidget {
  const UserTagPage({super.key});

  @override
  State<UserTagPage> createState() => _UserTagPageState();
}

class _UserTagPageState extends State<UserTagPage> {
  RxList<String> tags = <String>[].obs;
  List<TextEditingController> controllers = [];

  @override
  void initState() {
    super.initState();
    final args = Get.arguments;
    if (args != null && args is List<String>) {
      tags.assignAll(args);
    }
    if (tags.isNotEmpty) {
      for (var i = 0; i < tags.length; i++) {
        TextEditingController controller = TextEditingController(text: tags[i]);
        controllers.add(controller);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Obx(() => Text("自定义标签(${tags.length}/3)")),
        actions: [
          AppBgView(
            height: 22.w,
            radius: 11.w,
            backgroundColor: AppColor.color_27d4d0,
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            text: '保存',
            textColor: AppColor.white,
            onTap: () {
              if (tags.isNotEmpty) {
                for (var i = 0; i < tags.length; i++) {
                  tags[i] = controllers[i].text;
                  if (tags[i].isEmpty) {
                    tags.removeAt(i);
                  }
                }
              }
              Get.back(result: tags);
            },
          ),
          15.horizontalSpace,
        ],
      ),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return Column(
      children: [
        20.verticalSpace,
        Obx(() => ListView.separated(
              shrinkWrap: true,
              itemCount: tags.length,
              padding: EdgeInsets.zero,
              itemBuilder: (context, index) {
                return _buildItemView(tags[index], index);
              },
              separatorBuilder: (_, __) => 12.verticalSpace,
            )),
        Obx(() => tags.isNotEmpty ? 40.verticalSpace : 0.verticalSpace),
        AppBgView(
          backgroundColor: AppColor.color_eafafb,
          height: 40.w,
          onTap: () => addNewTag(),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.add_box_rounded,
                  color: AppColor.color_27d4d0, size: 20.w),
              5.horizontalSpace,
              Obx(() => TextView(
                    text: "加一个标签(${tags.length}/3)",
                    fontSize: 14.w,
                    color: AppColor.color_27d4d0,
                  )),
            ],
          ),
        ),
      ],
    );
  }

  _buildItemView(String item, int index) {
    return AppBgView(
      height: 40.w,
      backgroundColor: AppColor.color_eafafb,
      padding: EdgeInsets.symmetric(horizontal: 25.w),
      alignment: Alignment.center,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          TextView(
            text: "标签${index + 1}",
            fontSize: 14.w,
            color: AppColor.color_27d4d0,
            fontWeight: FontWeight.w600,
          ),
          50.horizontalSpace,
          Expanded(
            child: TextField(
              controller: controllers[index],
              style: TextStyle(color: AppColor.color_27d4d0, fontSize: 14.w),
              inputFormatters: [LengthLimitingTextInputFormatter(6)],
              decoration: InputDecoration(
                hintText: "请输入标签(1-6个字)",
                hintStyle: TextStyle(
                  color: AppColor.color_27d4d0,
                  fontSize: 12.w,
                ),
                border: InputBorder.none,
              ),
            ),
          ),
        ],
      ),
    );
  }

  addNewTag() {
    if (tags.length < 3) {
      tags.add("");
      TextEditingController controller = TextEditingController(text: "");
      controllers.add(controller);
    }
  }
}
