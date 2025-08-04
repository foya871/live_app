import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/components/easy_toast.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/http/api/api.dart';
import 'package:live_app/model/community/community_model.dart';
import 'package:live_app/utils/color.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/views/community/community_page_controller.dart';

class CommunityBottomCell extends StatefulWidget {
  const CommunityBottomCell({
    super.key,
    required this.model,
  });

  final CommunityModel model;

  @override
  State createState() => _CommunityBottomCellState();
}

class _CommunityBottomCellState extends State<CommunityBottomCell> {
  final CommunityPageController controller =
      Get.find<CommunityPageController>();

  Future shareDialog() {
    return showDialog(
      context: Get.context!,
      barrierDismissible: true,
      builder: (context) {
        return Dialog(
          backgroundColor: COLOR.transparent,
          child: Stack(
            clipBehavior: Clip.none,
            children: <Widget>[
              Container(
                width: 300.w,
                height: 233.w,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18.w),
                ),
                child: Column(
                  children: <Widget>[
                    Text(
                      '分享链接',
                      style: TextStyle(
                        color: COLOR.black,
                        fontSize: 16.w,
                        fontWeight: FontWeight.w500,
                      ),
                    ).marginOnly(top: 64.w),
                    Text(
                      controller.shareResp.value.url ?? '',
                      style: TextStyle(
                        color: COLOR.color_ff6969,
                        fontSize: 14.w,
                        fontWeight: FontWeight.w500,
                      ),
                    ).marginOnly(top: 14.w),
                    Container(
                      width: 240.w,
                      height: 38.w,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(
                              AppImagePath.community_share_dialog_btn),
                          fit: BoxFit.fill,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          '复制分享链接',
                          style: TextStyle(
                            color: COLOR.white,
                            fontSize: 14.w,
                            fontWeight: FontWeight.w500,
                          ),
                        ).onOpaqueTap(() {
                          Navigator.pop(context);
                          Clipboard.setData(ClipboardData(
                              text: controller.shareResp.value.url ?? ''));
                          EasyToast.show('复制成功');
                        }),
                      ),
                    ).marginOnly(top: 16.w),
                    Text(
                      '取消',
                      style: TextStyle(
                        color: COLOR.color_919192,
                        fontSize: 14.w,
                      ),
                    ).marginOnly(top: 15.w).onOpaqueTap(() {
                      Navigator.pop(context);
                    }),
                  ],
                ),
              ),
              Positioned(
                top: -60.w,
                left: 0,
                right: 0,
                child: Center(
                  child: Image.asset(
                    AppImagePath.community_share_dialog_icon,
                    width: 182.w,
                    fit: BoxFit.fill,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future communityPraise(int dynamicId, bool isLike) async {
    final result = await Api.communityPraise(
      dynamicId: dynamicId,
      isLike: isLike,
    );
    if (result) {
      setState(() {
        if (isLike == true) {
          widget.model.fakeLikes = (widget.model.fakeLikes! - 1);
        } else {
          widget.model.fakeLikes = (widget.model.fakeLikes! + 1);
        }
        widget.model.like = !isLike;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Padding(
          padding: EdgeInsets.symmetric(vertical: 15.w),
          child: Row(
            children: <Widget>[
              Image.asset(
                widget.model.like == true
                    ? AppImagePath.community_praise
                    : AppImagePath.community_praise_no,
                width: 17.w,
                height: 17.w,
              ),
              Text(
                '${widget.model.fakeLikes ?? 0}',
                style: TextStyle(
                  color: COLOR.color_b9b9b9,
                  fontSize: 12.w,
                ),
              ).marginOnly(left: 5.w),
            ],
          ).onOpaqueTap(() {
            communityPraise(
                widget.model.dynamicId ?? 0, widget.model.like ?? false);
          }),
        ),
        Padding(
          padding: EdgeInsets.symmetric(vertical: 15.w),
          child: Row(
            children: <Widget>[
              Image.asset(
                AppImagePath.community_comment,
                width: 17.w,
                height: 17.w,
              ),
              Text(
                '${widget.model.commentNum ?? 0}',
                style: TextStyle(
                  color: COLOR.color_b9b9b9,
                  fontSize: 12.w,
                ),
              ).marginOnly(left: 5.w),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(vertical: 15.w),
          child: Row(
            children: <Widget>[
              Image.asset(
                AppImagePath.community_share,
                width: 17.w,
                height: 17.w,
              ),
              Text(
                '分享',
                style: TextStyle(
                  color: COLOR.color_b9b9b9,
                  fontSize: 12.w,
                ),
              ).marginOnly(left: 5.w),
            ],
          ).onOpaqueTap(() {
            shareDialog();
          }),
        ),
      ],
    );
  }
}
