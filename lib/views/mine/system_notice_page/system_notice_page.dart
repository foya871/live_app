import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:live_app/assets/app_color.dart';
import 'package:live_app/components/diolog/dialog.dart';
import 'package:live_app/components/image_view.dart';
import 'package:live_app/components/rich_text_view.dart';
import 'package:live_app/components/text_view.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/model/mine/system_notice_model.dart';
import 'package:live_app/routes/routes.dart';
import 'package:live_app/utils/ad_jump.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/utils/utils.dart';

import '../../../components/no_more/no_data.dart';
import '../../../components/no_more/no_more.dart';
import 'system_notice_page_controller.dart';

class SystemNoticePage extends GetView<SystemNoticePageController> {
  const SystemNoticePage({super.key});

//合作
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const TextView(text: "系统通知"),
        actions: [
          ImageView(
            src: AppImagePath.mine_delete,
            width: 15.w,
            height: 16.w,
          ).onOpaqueTap(() {
            showAlertDialog(
              context,
              title: '清空消息',
              message: '本次将清空系统消息，清空操作不可逆，是否继续清空?',
              rightText: '清空',
              onRightButton: () {
                controller.clearSystemNoticeData();
              },
            );
          }),
          30.horizontalSpace,
        ],
      ),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return EasyRefresh(
      controller: controller.refreshController,
      refreshOnStart: true,
      onRefresh: () async {
        controller.getSystemNoticeData(isRefresh: true);
      },
      onLoad: () async {
        controller.getSystemNoticeData(isRefresh: false);
      },
      child: PagedListView.separated(
        pagingController: controller.pagingController,
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 20.w),
        builderDelegate: PagedChildBuilderDelegate<SystemNoticeModel>(
          firstPageProgressIndicatorBuilder: (context) =>
              const SizedBox.shrink(),
          newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
          noMoreItemsIndicatorBuilder: (context) => const NoMore(),
          noItemsFoundIndicatorBuilder: (context) => const NoData(),
          itemBuilder: (context, value, index) => _buildItemView(value),
        ),
        separatorBuilder: (context, index) => 20.verticalSpace,
      ),
    );
  }

  _buildItemView(SystemNoticeModel item) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ImageView(
          src: item.producerLogo ?? '',
          width: 40.w,
          height: 40.w,
          borderRadius: BorderRadius.circular(20.w),
          defaultPlace: AppImagePath.app_default_avatar,
        ),
        10.horizontalSpace,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextView(
                text: item.producerName ?? '',
                fontSize: 15.w,
                color: AppColor.color_333333,
                fontWeight: FontWeight.w500,
              ),
              8.verticalSpace,
              Row(
                children: [
                  RichTextView(
                    text: "${item.content}",
                    specifyTexts: [item.link ?? ""],
                    style: TextStyle(
                      fontSize: 13.w,
                      color: AppColor.color_27d4d0,
                      fontWeight: FontWeight.w500,
                    ),
                    highlightStyle: TextStyle(
                      fontSize: 13.w,
                      color: AppColor.color_27d4d0,
                      fontWeight: FontWeight.w500,
                    ),
                    onTap: (p0) {},
                  ),
                  const Spacer(),
                  10.horizontalSpace,
                  Row(
                    children: [
                      TextView(
                        text: item.informationType == 1 ? "商务合作" : "查看详情",
                        fontSize: 12.w,
                        color: AppColor.color_27d4d0,
                        fontWeight: FontWeight.w500,
                      ),
                      Icon(
                        Icons.arrow_forward_ios,
                        size: 12.w,
                        color: AppColor.color_27d4d0,
                      ),
                    ],
                  ),
                ],
              ),
              8.verticalSpace,
              TextView(
                text: Utils.dateFmt(item.createdAt ?? ""),
                fontSize: 12.w,
                color: AppColor.color_B0B0B0,
              ),
              if (item.informationType == 0) 8.verticalSpace,
              Container(width: 1.w, color: AppColor.color_F0F0F0),
            ],
          ),
        ),
      ],
    ).onOpaqueTap(() {
      if (item.link?.isNotEmpty == true) {
        jumpExternalAddress(item.link!, null);
      } else {
        ///
        showToast('跳转链接非法！');
      }
    });
  }
}
