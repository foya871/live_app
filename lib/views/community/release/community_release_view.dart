import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/routes/routes.dart';
import 'package:live_app/services/user_service.dart';
import 'package:live_app/utils/extension.dart';

import '../../../utils/dialog_utils.dart';

class CommunityReleaseView extends StatelessWidget {
  CommunityReleaseView({super.key});

  final user = Get.find<UserService>().user;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      AppImagePath.community_release,
      width: 73.w,
      height: 62.w,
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
