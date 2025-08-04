import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/utils/color.dart';
import 'package:live_app/utils/extension.dart';

class FeedbackDialog extends StatefulWidget {
  const FeedbackDialog({
    super.key,
    required this.success,
  });

  final Function success;

  @override
  State createState() => _FeedbackDialogState();
}

class _FeedbackDialogState extends State<FeedbackDialog> {
  final FixedExtentScrollController _scrollController =
      FixedExtentScrollController(initialItem: 50);
  int selectedIndex = 2;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  int _getHighlightedIndex(int index) {
    int actualIndex = index % feedbackOptions.length;
    return actualIndex;
  }

  final List<String> feedbackOptions = [
    "购买VIP",
    "充值问题",
    "视频播放",
    "视频通话",
    "功能建议",
    "其它问题",
  ];

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        width: 300.w,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18.w),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            SizedBox(
              height: 46.w,
              child: Stack(
                children: <Widget>[
                  Align(
                    alignment: Alignment.center,
                    child: Text(
                      '反馈类型',
                      style: TextStyle(
                        color: COLOR.black,
                        fontSize: 16.w,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Positioned(
                    right: 0,
                    child: Padding(
                      padding: EdgeInsets.all(17.w),
                      child: Image.asset(
                        AppImagePath.community_dialog_close,
                        width: 12.w,
                        height: 12.w,
                      ).onOpaqueTap(() {
                        Navigator.pop(context);
                      }),
                    ),
                  ),
                ],
              ),
            ),
            Stack(
              children: <Widget>[
                SizedBox(
                  height: 250.w,
                  child: ListWheelScrollView.useDelegate(
                    controller: _scrollController,
                    itemExtent: 50.w,
                    physics: const FixedExtentScrollPhysics(),
                    onSelectedItemChanged: (index) {
                      setState(() {
                        selectedIndex = _getHighlightedIndex(index);
                      });
                    },
                    childDelegate: ListWheelChildBuilderDelegate(
                      builder: (context, index) {
                        int actualIndex = _getHighlightedIndex(index);
                        bool isHighlighted = actualIndex == selectedIndex;
                        return Container(
                          width: double.infinity,
                          alignment: Alignment.center,
                          child: Text(
                            feedbackOptions[actualIndex],
                            style: TextStyle(
                              fontSize: 15.w,
                              color: isHighlighted
                                  ? COLOR.color_333333
                                  : COLOR.color_919192,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        );
                      },
                      childCount: 1000,
                    ),
                  ),
                ),
                Positioned(
                  top: 90.w,
                  left: 0,
                  right: 0,
                  child: Divider(
                    color: COLOR.color_e1e1e1,
                    thickness: 1.w,
                  ),
                ),
                Positioned(
                  top: 145.w,
                  left: 0,
                  right: 0,
                  child: Divider(
                    color: COLOR.color_e1e1e1,
                    thickness: 1.w,
                  ),
                ),
              ],
            ),
            Image.asset(
              AppImagePath.community_save,
              width: double.infinity,
              height: 38.w,
            )
                .marginOnly(left: 22.w, top: 15.w, right: 22.w, bottom: 30.w)
                .onOpaqueTap(() {
              widget.success(feedbackOptions[selectedIndex]);
              Navigator.pop(context);
            }),
          ],
        ),
      ),
    );
  }
}
