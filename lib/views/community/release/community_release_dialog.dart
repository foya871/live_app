import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/routes/routes.dart';
import 'package:live_app/services/user_service.dart';
import 'package:live_app/utils/dialog_utils.dart';
import 'package:live_app/utils/extension.dart';

class CommunityReleaseDialog extends StatelessWidget {
  CommunityReleaseDialog({super.key});

  final user = Get.find<UserService>().user;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      AppImagePath.community_topic_subscribe,
      width: 66.w,
      height: 22.w,
    ).onOpaqueTap(() {
      final isVip = Get.find<UserService>().isVip;
      if (!isVip) {
        DialogUtils.showOpenVipDialog();
        return;
      }
      Get.toNamed(Routes.communityRelease);
    });
  }
}
