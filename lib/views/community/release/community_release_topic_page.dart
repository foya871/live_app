import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/components/image_upload/image_upload.dart';
import 'package:live_app/components/video_upload/video_upload.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/utils/color.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/views/community/release/community_release_topic_page_controller.dart';

class CommunityReleaseTopicPage
    extends GetView<CommunityReleaseTopicPageController> {
  const CommunityReleaseTopicPage({super.key});

  AppBar _buildAppBar() {
    return AppBar(
      shadowColor: const Color.fromRGBO(0, 0, 0, 0),
      iconTheme: const IconThemeData(color: COLOR.black),
      backgroundColor: COLOR.transparent,
      title: Text(
        '发布树洞',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: COLOR.color_282828,
          fontSize: 16.w,
        ),
      ),
      centerTitle: true,
      actions: [
        Image.asset(
          AppImagePath.community_release_btn02,
          width: 66.w,
          height: 22.w,
        ).marginOnly(right: 12.w).onOpaqueTap(() {
          controller.release();
        }),
      ],
    );
  }

  _buildContent() {
    return Container(
      width: controller.screenWidth.value.w,
      height: 200.w,
      decoration: BoxDecoration(
        color: COLOR.transparent,
        borderRadius: BorderRadius.circular(8.w),
      ),
      child: TextField(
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
          contentPadding: EdgeInsets.symmetric(vertical: 8.w, horizontal: 8.w),
          hintText: '此情此景，只想一吐为快!(0-500字)',
          counterText: '',
          hintStyle: TextStyle(
            color: COLOR.color_919192,
            fontSize: 14.w,
            fontWeight: FontWeight.w500,
          ),
          border: InputBorder.none,
        ),
      ),
    ).marginOnly(left: 12.w, right: 12.w).sliver;
  }

  _buildReleaseImageView() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Flexible(child: ImageUpload(
          width: (ScreenUtil().screenWidth - 32.w) / 2,
          success: (v) {
            controller.addImages(v);
          },
        )),
        8.horizontalSpace,
        const Flexible(child: SizedBox.shrink()),
      ],
    ).marginOnly(left: 12.w, top: 24.w, right: 12.w).sliver;
  }

  _buildReleaseVideoView() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Flexible(child: VideoUpload(
          width: (ScreenUtil().screenWidth - 32.w) / 2,
          success: (v) {
            controller.addVideo(v);
          },
        )),
        8.horizontalSpace,
        Flexible(child: ImageUpload(
          width: (ScreenUtil().screenWidth - 32.w) / 2,
          success: (v) {
            controller.addVideo(v);
          },
          limit: 1,
          isImage: true,
        )),
      ],
    ).marginOnly(left: 12.w, top: 24.w, right: 12.w).sliver;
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
                _buildContent(),
                _buildReleaseImageView(),
                _buildReleaseVideoView(),
              ],
            ),
          ),
        ],
      ).onOpaqueTap(() {
        FocusManager.instance.primaryFocus?.unfocus();
      }),
    );
  }
}
