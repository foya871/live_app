import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/components/diolog/dialog.dart';
import 'package:live_app/components/image_upload/image_upload.dart';
import 'package:live_app/components/upload/upload_utils.dart';
import 'package:live_app/components/video_upload/video_upload.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/utils/color.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/views/community/record/voice_recorder_view.dart';
import 'package:live_app/views/community/release/community_release_page_controller.dart';
import 'package:live_app/views/community/topic/topic_select_page.dart';

class CommunityReleasePage extends GetView<CommunityReleasePageController> {
  const CommunityReleasePage({super.key});

  AppBar _buildAppBar() {
    return AppBar(
      shadowColor: const Color.fromRGBO(0, 0, 0, 0),
      iconTheme: const IconThemeData(color: COLOR.black),
      backgroundColor: COLOR.transparent,
      title: Text(
        '发布动态',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: COLOR.color_282828,
          fontSize: 16.w,
        ),
      ),
      centerTitle: true,
      actions: [
        Image.asset(
          AppImagePath.community_release_btn,
          width: 50.w,
          height: 22.w,
        ).marginOnly(right: 12.w).onOpaqueTap(() {
          controller.release();
        }),
      ],
    );
  }

  _buildTopic() {
    return Obx(() {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            width: double.infinity,
            height: 26.w,
            decoration: const BoxDecoration(
              color: COLOR.color_eafafb,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Image.asset(
                      AppImagePath.community_topic_icon,
                      width: 18.w,
                      height: 18.w,
                    ),
                    Text(
                      '选择话题',
                      style: TextStyle(
                        color: COLOR.color_27d4d0,
                        fontSize: 12.w,
                      ),
                    ).marginOnly(left: 8.w),
                  ],
                ),
                Image.asset(
                  AppImagePath.community_arrow_blue,
                  width: 16.w,
                  height: 16.w,
                ),
              ],
            ).marginOnly(left: 12.w, right: 12.w),
          ).onOpaqueTap(() {
            Navigator.push(
              Get.context!,
              MaterialPageRoute(
                builder: (context) => TopicSelectPage(
                  success: (list) {
                    controller.success(list);
                  },
                ),
              ),
            );
          }),
          Wrap(
            spacing: 20.w,
            runSpacing: 0.w,
            children: controller.topics.map((e) {
              return Padding(
                padding: EdgeInsets.only(top: 20.w),
                child: Text(
                  '#${e.name}',
                  style: TextStyle(
                    color: COLOR.color_27d4d0,
                    fontSize: 12.w,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              );
            }).toList(),
          ).marginOnly(left: 12.w),
        ],
      ).sliver;
    });
  }

  _buildTitle() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            Text(
              '标题',
              style: TextStyle(
                color: COLOR.color_282828,
                fontSize: 16.w,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              '',
              style: TextStyle(
                color: COLOR.color_7B808E,
                fontSize: 11.w,
              ),
            ),
          ],
        ),
        Container(
          width: controller.screenWidth.value.w,
          height: 40.w,
          decoration: BoxDecoration(
            color: COLOR.color_f3f3f3,
            borderRadius: BorderRadius.circular(8.w),
          ),
          child: TextField(
            focusNode: controller.focusNode,
            controller: controller.titleEditingController,
            maxLines: null,
            maxLength: 20,
            keyboardType: TextInputType.multiline,
            style: TextStyle(
              color: COLOR.black,
              fontSize: 14.w,
              fontWeight: FontWeight.w500,
            ),
            decoration: InputDecoration(
              contentPadding:
                  EdgeInsets.symmetric(vertical: 11.w, horizontal: 8.w),
              hintText: '请输入标题',
              counterText: '',
              hintStyle: TextStyle(
                color: COLOR.color_919192,
                fontSize: 14.w,
                fontWeight: FontWeight.w500,
              ),
              border: InputBorder.none,
            ),
            onChanged: (text) {},
          ),
        ).marginOnly(top: 10.w),
      ],
    ).marginOnly(left: 12.w, top: 20.w, right: 12.w).sliver;
  }

  _buildContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            Text(
              '正文',
              style: TextStyle(
                color: COLOR.black,
                fontSize: 16.w,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              '',
              style: TextStyle(
                color: COLOR.color_7B808E,
                fontSize: 11.w,
              ),
            ),
          ],
        ),
        Container(
          width: controller.screenWidth.value.w,
          height: 300.w,
          decoration: BoxDecoration(
            color: COLOR.color_f3f3f3,
            borderRadius: BorderRadius.circular(8.w),
          ),
          child: Stack(
            children: <Widget>[
              TextField(
                focusNode: controller.contentFocusNode,
                controller: controller.contentEditingController,
                maxLines: 13,
                maxLength: controller.maxLength,
                keyboardType: TextInputType.multiline,
                style: TextStyle(
                  color: COLOR.black,
                  fontSize: 14.w,
                  fontWeight: FontWeight.w500,
                ),
                decoration: InputDecoration(
                  contentPadding:
                      EdgeInsets.symmetric(vertical: 8.w, horizontal: 8.w),
                  hintText: '述说内心深处的秘密，让灵魂得到释放!',
                  counterText: '',
                  hintStyle: TextStyle(
                    color: COLOR.color_919192,
                    fontSize: 14.w,
                    fontWeight: FontWeight.w500,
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
                    '${controller.number.value}/500',
                    style: TextStyle(
                      color: COLOR.color_8e8e93,
                      fontSize: 13.w,
                    ),
                  ),
                );
              }),
            ],
          ),
        ).marginOnly(top: 10.w),
      ],
    ).marginOnly(left: 12.w, top: 24.w, right: 12.w).sliver;
  }

  _buildPrice() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          '设置金额',
          style: TextStyle(
            color: COLOR.black,
            fontSize: 16.w,
            fontWeight: FontWeight.w500,
          ),
        ),
        Container(
          width: controller.screenWidth.value.w,
          height: 40.w,
          decoration: BoxDecoration(
            color: COLOR.color_f3f3f3,
            borderRadius: BorderRadius.circular(5.w),
          ),
          child: TextField(
            focusNode: controller.priceFocusNode,
            controller: controller.priceEditingController,
            maxLines: 1,
            maxLength: 3,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [
              controller.priceInputFormatter,
              LengthLimitingTextInputFormatter(3),
            ],
            style: TextStyle(
              color: COLOR.black,
              fontSize: 14.w,
              fontWeight: FontWeight.w500,
            ),
            decoration: InputDecoration(
              contentPadding:
                  EdgeInsets.symmetric(vertical: 11.w, horizontal: 8.w),
              hintText: '请设置视频价格0～999金币，不设置则免费',
              counterText: '',
              hintStyle: TextStyle(
                color: COLOR.color_919192,
                fontSize: 14.w,
                fontWeight: FontWeight.w500,
              ),
              border: InputBorder.none,
              prefixText: '¥',
            ),
            onChanged: (text) {},
          ),
        ).marginOnly(top: 10.w),
      ],
    ).marginOnly(left: 12.w, top: 24.w, right: 12.w, bottom: 100.w).sliver;
  }

  _buildReleaseImageView() {
    return ImageUpload(
      width: (controller.screenWidth.value - 32) / 2,
      // width: 164,
      success: (v) {
        controller.addImages(v);
      },
    ).marginOnly(left: 12.w, top: 24.w, right: 12.w).sliver;
  }

  _buildReleaseVideoView() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        VideoUpload(
          width: (controller.screenWidth.value - 32) / 2,
          success: (v) {
            controller.addVideo(v);
          },
        ),
        ImageUpload(
          width: (controller.screenWidth.value - 32) / 2,
          success: (v) {
            controller.addCoverImg(v);
          },
          limit: 1,
          isImage: true,
        ).marginOnly(left: 8.w),
      ],
    ).marginOnly(left: 12.w, top: 24.w, right: 12.w).sliver;
  }

  _buildBottom() {
    return Column(
      children: <Widget>[
        Divider(
          color: COLOR.color_F0F0F0,
          thickness: 1.w,
          height: 0.w,
        ).marginOnly(left: 12.w, right: 12.w),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Image.asset(
              AppImagePath.community_voice,
              width: 74.w,
              height: 26.w,
            ).onOpaqueTap(() {
              showVoiceDialog(onConfirm: (path, duration) {
                File file = File(path);
                if (file.existsSync()) {
                  UploadUtils.uploadAudio(file.readAsBytesSync(), (progress) {})
                      .then((value) {
                    if (value.isNotEmpty) {
                      controller.addAudio(value, duration);
                    }
                  });
                }
              });
            }),
            // Column(
            //   crossAxisAlignment: CrossAxisAlignment.end,
            //   children: <Widget>[
            //     Row(
            //       children: <Widget>[
            //         Obx(() {
            //           return Image.asset(
            //             controller.featuredOrFans.value == true
            //                 ? AppImagePath.community_voice_selected
            //                 : AppImagePath.community_voice_selected_no,
            //             width: 18.w,
            //             height: 18.w,
            //           ).onOpaqueTap(() {
            //             controller.changeSwitch();
            //           });
            //         }),
            //         Text(
            //           '设为粉丝团专属内容',
            //           style: TextStyle(
            //             color: COLOR.color_27d4d0,
            //             fontSize: 14.w,
            //           ),
            //         ).marginOnly(left: 5.w),
            //       ],
            //     ),
            //     Text(
            //       '注:选择后只有加入粉丝团的用户才能浏览',
            //       style: TextStyle(
            //         color: COLOR.color_919192,
            //         fontSize: 12.w,
            //       ),
            //     ).marginOnly(top: 5.w),
            //   ],
            // ),
          ],
        ).marginOnly(left: 12.w, top: 25.w, right: 12.w, bottom: 25.w),
      ],
    );
  }

  voiceDialog() {
    return showModalBottomSheet(
        context: Get.context!,
        backgroundColor: Colors.transparent,
        builder: (BuildContext context) {
          return Container(
            width: double.infinity,
            height: 435.w,
            decoration: BoxDecoration(
              color: COLOR.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(18.w),
                topRight: Radius.circular(18.w),
              ),
            ),
            child: Column(
              children: <Widget>[
                Container(
                  width: 148.w,
                  height: 4.w,
                  decoration: BoxDecoration(
                    color: COLOR.color_e2e2e2,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(2.w),
                      topRight: Radius.circular(2.w),
                    ),
                  ),
                ).marginOnly(top: 12.w),
                Text(
                  '发语音',
                  style: TextStyle(
                    color: COLOR.black,
                    fontSize: 14.w,
                    fontWeight: FontWeight.w500,
                  ),
                ).marginOnly(top: 14.w),
                Divider(
                  color: COLOR.color_F0F0F0,
                  thickness: 1.w,
                  height: 0.w,
                ).marginOnly(left: 12.w, top: 15.w, right: 12.w),
                VoiceRecorderView(
                  success: (path, recordDuration) {
                    File file = File(path);
                    if (file.existsSync()) {
                      UploadUtils.uploadAudio(
                              file.readAsBytesSync(), (progress) {})
                          .then((value) {
                        if (value.isNotEmpty) {
                          controller.addAudio(value, recordDuration);
                        }
                      });
                    }
                  },
                ).marginOnly(top: 50.w),
              ],
            ),
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    controller.screenWidth.value = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: _buildAppBar(),
      body: Flex(
        direction: Axis.vertical,
        children: <Widget>[
          Expanded(
            child: CustomScrollView(
              slivers: <Widget>[
                _buildTopic(),
                _buildTitle(),
                _buildContent(),
                _buildReleaseImageView(),
                _buildReleaseVideoView(),
                if (controller.user.userType == 3) _buildPrice(),
              ],
            ),
          ),
          _buildBottom(),
        ],
      ).onOpaqueTap(() {
        FocusManager.instance.primaryFocus?.unfocus();
      }),
    );
  }
}
