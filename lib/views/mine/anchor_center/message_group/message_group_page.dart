import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/assets/app_color.dart';
import 'package:live_app/components/app_bg_view.dart';
import 'package:live_app/components/diolog/dialog.dart';
import 'package:live_app/components/image_view.dart';
import 'package:live_app/components/text_view.dart';
import 'package:live_app/components/upload/upload_utils.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/utils/color.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/utils/logger.dart';

import '../../../../model/anchor/set_up_messages_model.dart';
import 'message_group_page_controller.dart';

class MessageGroupPage extends GetView<MessageGroupPageController> {
  const MessageGroupPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_FEFEFE,
      appBar: AppBar(
        title: const Text('消息组'),
        actions: [
          AppBgView(
            height: 30.w,
            radius: 15.w,
            backgroundColor: AppColor.color_27d4d0,
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            margin: EdgeInsets.only(right: 15.w),
            text: "点击保存",
            textSize: 14.w,
            textColor: AppColor.white,
            onTap: () => controller.saveMessages(),
          )
        ],
      ),
      body: _buildBodyView(),
    );
  }

  Widget _buildBodyView() {
    return SingleChildScrollView(
      child: Column(
        children: [
          20.verticalSpace,
          TextView(
            text: "注：编辑消息组，自动发送消息搭讪新用户，能帮您快速提升人气及关注度",
            fontSize: 14.w,
            color: AppColor.color_919192,
          ).paddingHorizontal(15.w),
          20.verticalSpace,
          Container(height: 6.w, color: COLOR.color_f7f7f7),
          30.verticalSpace,
          _buildMessageView(),
          20.verticalSpace,
          _buildAddMessageButton(),
          20.verticalSpace,
        ],
      ),
    );
  }

  _buildMessageView() {
    return Obx(() => ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: controller.messages.length,
          itemBuilder: (context, index) {
            final item = controller.messages[index];
            return _buildItemView(item, index);
          },
          separatorBuilder: (BuildContext context, int index) =>
              20.verticalSpace,
        ));
  }

  Widget _buildItemView(SetUpMessagesModel item, int index) {
    return Obx(() {
      final isText = (item.type == 1).obs;
      return AppBgView(
        height: 40.w,
        radius: 8.w,
        backgroundColor: AppColor.color_F5F5F5,
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        margin: EdgeInsets.only(bottom: 10.w),
        child: Row(
          children: [
            Expanded(
              child: isText.value
                  ? _buildItemTextView(controller.textControllers[index])
                  : GestureDetector(
                      onLongPress: () {
                        showVoiceDialog(onConfirm: (path, duration) {
                          File file = File(path);
                          if (file.existsSync()) {
                            UploadUtils.uploadAudio(
                                    file.readAsBytesSync(), (progress) {})
                                .then((value) {
                              if (value.isNotEmpty) {
                                item.path = value;
                                item.second = duration;
                                item.md5 = UploadUtils.generateTaskId(
                                    file.readAsBytesSync());
                                item.size = file.lengthSync();
                                controller.messages.refresh();
                              }
                            });
                          }
                        });
                      },
                      onTap: () => controller.playAudio(item.path ?? ""),
                      child: _buildItemVoiceView(
                          item.path ?? "", item.second ?? 0),
                    ),
            ),
            45.horizontalSpace,
            GestureDetector(
              onTap: () => controller.toggleMessageType(index),
              child: Row(
                children: [
                  TextView(
                    text: isText.value ? "切换成语音" : "切换成文字",
                    fontSize: 14.w,
                    color: AppColor.color_27d4d0,
                  ),
                  3.horizontalSpace,
                  Icon(Icons.arrow_forward_ios_rounded,
                      color: AppColor.color_27d4d0, size: 15.w),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildItemTextView(TextEditingController controller) {
    return TextField(
      controller: controller,
      style: TextStyle(fontSize: 14.w, color: COLOR.black),
      decoration: InputDecoration(
        border: InputBorder.none,
        hintText: '请输入消息内容(0/20)',
        hintStyle: TextStyle(fontSize: 14.w, color: COLOR.color_999999),
      ),
    );
  }

  Widget _buildItemVoiceView(String path, int second) {
    return AppBgView(
      height: 26.w,
      radius: 13.w,
      backgroundColor: AppColor.color_48d066,
      child: Row(
        children: [
          10.horizontalSpace,
          ImageView(
            src: second > 0
                ? AppImagePath.mine_anchor_speaker
                : AppImagePath.mine_anchor_mike,
            width: 10.w,
          ),
          5.horizontalSpace,
          TextView(
            text: second > 0 ? "${second}s" : "发语音（按住说话）",
            fontSize: 14.w,
            color: COLOR.white,
          ),
          5.horizontalSpace,
        ],
      ),
    );
  }

  Widget _buildAddMessageButton() {
    return AppBgView(
      backgroundColor: AppColor.color_eafafb,
      height: 40.w,
      onTap: () => controller.addNewMessage(),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.add_box_rounded, color: AppColor.color_27d4d0, size: 20.w),
          5.horizontalSpace,
          Obx(() => TextView(
                text: "加一组消息(${controller.messages.length}/10)",
                fontSize: 14.w,
                color: AppColor.color_27d4d0,
              )),
        ],
      ),
    );
  }
}
