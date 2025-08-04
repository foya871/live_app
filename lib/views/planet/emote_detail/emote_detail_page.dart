import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/components/app_bg_view.dart';
import 'package:live_app/components/easy_button.dart';
import 'package:live_app/components/image_view.dart';
import 'package:live_app/utils/app_utils.dart';
import 'package:live_app/utils/dialog_utils.dart';
import 'package:live_app/utils/utils.dart';

import '../../../assets/app_color.dart';
import '../../../utils/widget_utils.dart';
import 'emote_detail_logic.dart';
import 'emote_detail_state.dart';

class EmoteDetailPage extends StatefulWidget {
  const EmoteDetailPage({super.key});

  @override
  State<EmoteDetailPage> createState() => _EmoteDetailPageState();
}

class _EmoteDetailPageState extends State<EmoteDetailPage> {
  final EmoteDetailLogic logic = Get.put(EmoteDetailLogic());
  final EmoteDetailState state = Get.find<EmoteDetailLogic>().state;

  @override
  void dispose() {
    Get.delete<EmoteDetailLogic>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: WidgetUtils.buildRxAppBar(state.title),
      body: Column(
        children: [
          Expanded(
            child: Obx(() {
              if (isEmpty(state.info.value.imgUrls)) return Container();
              return SingleChildScrollView(
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 12.w),
                  alignment: Alignment.center,
                  child: Wrap(
                    runSpacing: 8.w,
                    spacing: 6.w,
                    children: state.info.value.imgUrls?.map((item) {
                          return ImageView(
                            src: item,
                            borderRadius: BorderRadius.circular(8.r),
                            width: 108.w,
                            height: 108.w,
                          );
                        }).toList() ??
                        [],
                  ),
                ),
              );
            }),
          ),
          SizedBox(
            height: 10.h,
          ),
          Center(
            child: Obx(
              () {
                return EasyButton.child(
                  AppBgView(
                    text: logic.downloadText.value,
                    width: 282.w,
                    height: 38.h,
                    textStyle: TextStyle(
                      color: AppColor.white,
                      fontSize: 14.w,
                    ),
                    decoration: BoxDecoration(
                      color: AppColor.color_27d4d0,
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                  ),
                  onTap: () async {
                    final result = await logic.handleDownloadAction();
                    if (result == 0) {
                      if (state.info.value.downloadUrl != null) {
                        AppUtils.copyToClipboard(state.info.value.downloadUrl!);
                      }
                    } else if (result == 2) {
                      DialogUtils.showGoldNotEnoughDialog();
                    } else if (result == 3) {
                      DialogUtils.showOpenVipDialog();
                    }
                  },
                );
              },
            ),
          ),
          SizedBox(height: GetPlatform.isIOS ? 20.h : 10.h)
        ],
      ),
    );
  }
}
