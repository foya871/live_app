import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/components/image_upload/image_upload.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/utils/color.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/views/community/feedback/feedback_dialog.dart';
import 'package:live_app/views/community/feedback/feedback_page_controller.dart';

class FeedbackPage extends GetView<FeedbackPageController> {
  const FeedbackPage({super.key});

  AppBar _buildAppBar() => AppBar(
        shadowColor: const Color.fromRGBO(0, 0, 0, 0),
        iconTheme: const IconThemeData(color: COLOR.black),
        backgroundColor: COLOR.transparent,
        titleSpacing: 0,
        title: Text(
          '意见反馈',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: COLOR.color_282828,
            fontSize: 16.w,
            fontWeight: FontWeight.w500,
          ),
        ),
      );

  _buildContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          '反馈信息',
          style: TextStyle(
            color: COLOR.color_282828,
            fontSize: 16.w,
            fontWeight: FontWeight.w500,
          ),
        ).marginOnly(left: 12.w, top: 30.w),
        Container(
          width: double.infinity,
          height: 250.w,
          decoration: BoxDecoration(
            color: COLOR.color_f3f3f3,
            borderRadius: BorderRadius.circular(8.w),
          ),
          child: Stack(
            children: <Widget>[
              TextField(
                focusNode: controller.contentFocusNode,
                controller: controller.contentEditingController,
                maxLength: 300,
                maxLines: 12,
                keyboardType: TextInputType.multiline,
                style: TextStyle(
                  color: COLOR.black,
                  fontSize: 12.w,
                ),
                decoration: InputDecoration(
                  contentPadding:
                      EdgeInsets.symmetric(vertical: 10.w, horizontal: 10.w),
                  hintText: '请详细描述反馈信息',
                  counterText: '',
                  hintStyle: TextStyle(
                    color: COLOR.color_B0B0B0,
                    fontSize: 12.w,
                  ),
                  border: InputBorder.none,
                ),
                onChanged: (text) {
                  controller.updateNumber();
                },
              ),
              Obx(() {
                return Positioned(
                  right: 5.w,
                  bottom: 5.w,
                  child: Text(
                    '已输入${controller.number.value}/300',
                    style: TextStyle(
                      color: COLOR.black,
                      fontSize: 12.w,
                    ),
                  ),
                );
              }),
            ],
          ),
        ).marginOnly(left: 12.w, top: 12.w, right: 12.w),
      ],
    ).sliver;
  }

  _buildReleaseImage() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        ImageUpload(
          width: 106.w,
          success: (v) {
            controller.addImages(v);
          },
        ).marginOnly(left: 12.w, top: 35.w, right: 12.w, bottom: 50.w),
      ],
    ).sliver;
  }

  Future feedbackDialog() {
    return showDialog(
      context: Get.context!,
      barrierDismissible: true,
      builder: (context) {
        return FeedbackDialog(
          success: (v) {
            controller.feedbackTxt.value = v;
            controller.feedbackRelease.value.feedbackType = v;
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: Flex(
        direction: Axis.vertical,
        children: <Widget>[
          Expanded(
            child: CustomScrollView(
              slivers: <Widget>[
                Container(
                  width: double.infinity,
                  height: 40.w,
                  decoration: const BoxDecoration(
                    color: COLOR.color_eafafb,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Obx(() {
                        return Text(
                          controller.feedbackTxt.value != ''
                              ? controller.feedbackTxt.value
                              : '选择反馈类型',
                          style: TextStyle(
                            color: controller.feedbackTxt.value != ''
                                ? COLOR.black
                                : COLOR.color_27d4d0,
                            fontSize: 12.w,
                          ),
                        );
                      }),
                      Image.asset(
                        AppImagePath.community_arrow_blue,
                        width: 16.w,
                        height: 16.w,
                      )
                    ],
                  ).marginOnly(left: 24.w, right: 24.w),
                ).onOpaqueTap(() {
                  feedbackDialog();
                }).sliver,
                _buildContent(),
                _buildReleaseImage(),
              ],
            ).onOpaqueTap(() {
              FocusManager.instance.primaryFocus?.unfocus();
            }),
          ),
          Container(
            width: 282.w,
            height: 38.w,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage(AppImagePath.community_share_dialog_btn),
                fit: BoxFit.fill,
              ),
            ),
            child: Center(
              child: Text(
                '提交',
                style: TextStyle(
                  color: COLOR.white,
                  fontSize: 14.w,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          )
              .marginOnly(left: 40.w, right: 40.w, bottom: 30.w)
              .onOpaqueTap(() async {
            await controller.release();
          }),
        ],
      ),
    );
  }
}
