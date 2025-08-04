import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:live_app/components/app_bg_view.dart';
import 'package:live_app/components/base_page/base_loading_widget.dart';
import 'package:live_app/components/image_view.dart';
import 'package:live_app/components/no_more/no_data.dart';
import 'package:live_app/components/text_view.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/model/anchor/anchor_info_model.dart';
import 'package:live_app/routes/app_routes_jump.dart';
import 'package:live_app/utils/extension.dart';
import 'rc_type_page_controller.dart';

class RcTypePage extends GetView<RcTypePageController> {
  const RcTypePage({super.key});

  Widget _buildBox() {
    final rcItems = controller.types.value;
    if (rcItems.isEmpty) return const SizedBox.shrink();
    final gap = 10.w;
    final itemW = (Get.width - 14.w * 2 - gap * 2) / 3.0;
    final itemH = 120.w;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: rcItems.mapIndexed((i, e) {
        final isMe = i == controller.index.value;
        // final bgColor = isMe ? Color(0xff6559fc) : Colors.grey;
        // final txtColor = isMe ? Colors.white : Color(0xffd0d0d0);
        final src = isMe ? e.thumbnail : e.notSelected;
        return Container(
          width: itemW,
          height: itemH,
          alignment: Alignment.center,
          child: ImageView(
            src: src ?? '',
            width: itemW,
            height: 88.w,
            fit: BoxFit.cover,
          ).onTap(() => controller.selectTypeItem(i)),
        );
      }).toList(),
    ).baseMarginHorizontal;
  }

  ///情趣类型
  Widget _buildHeader() {
    return Column(
      children: [
        15.verticalSpaceFromWidth,
        _buildBox(),
        10.verticalSpaceFromWidth,
        const TextView(
          text: '系统智能速配，助您快速找到心仪的Ta',
          color: Color(0xff27d4d0),
        )
      ],
    );
  }

  List<Widget> _buildBottomRest() {
    return <Widget>[
      20.verticalSpaceFromWidth,
      Image.asset(
        AppImagePath.recommend_change,
        width: 282.w,
        height: 38.w,
      ).onTap(() => controller.pageController.appendPage(
            [],
            controller.page,
          )),
      20.verticalSpaceFromWidth,
      TextView(
        text: '返回',
        color: Colors.white,
        fontSize: 14.w,
        fontWeight: FontWeight.w400,
      ).onTap(() => Get.back()),
      35.verticalSpaceFromWidth,
    ];
  }

  _buildItemCell(AnchorInfoModel model, int index) {
    final bgs = [
      AppImagePath.recommend_type_bg_blue,
      AppImagePath.recommend_type_bg_pink,
      AppImagePath.recommend_type_bg_purple,
    ];
    final bgImgPath = bgs[index % 3];
    return AppBgView(
      imagePath: bgImgPath,
      height: 96.w,
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      onTap: () => Get.toUserMainHome(model.userId ?? 0),
      child: Row(
        children: [
          SizedBox(
            width: 74.w,
            height: 85.w,
            child: Stack(
              alignment: Alignment.center,
              children: [
                ImageView(
                  src: model.coverImg ?? '',
                  width: 74.w,
                  height: 74.w,
                  borderRadius: BorderRadius.circular(37.w),
                ),
                Positioned(
                  bottom: 0,
                  child: Image.asset(
                    AppImagePath.recommend_free,
                    width: 66.w,
                    height: 21.w,
                  ),
                )
              ],
            ),
          ),
          5.horizontalSpace,
          Expanded(
            child: SizedBox(
              height: 70.w,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: TextView(
                          text: model.nickName ?? '',
                          color: Colors.white,
                          fontSize: 14.w,
                          fontWeight: FontWeight.bold,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      3.horizontalSpace,
                      if (model.auth)
                        Image.asset(
                          AppImagePath.recommend_type_auth,
                          width: 47.w,
                          height: 16.w,
                        ),
                    ],
                  ),
                  TextView(
                    text: "${model.age ?? ''}岁/${model.job ?? ''}",
                    color: Colors.white,
                    fontSize: 11.w,
                    fontWeight: FontWeight.bold,
                  ),
                  if (model.interestType?.isEmpty == false)
                    TextView(
                      text: model.interestType!.join("/"),
                      color: Colors.white,
                      fontSize: 11.w,
                      fontWeight: FontWeight.bold,
                    ),
                ],
              ),
            ),
          ),
          5.horizontalSpace,
          SizedBox(
            width: 112.w,
            height: 70.w,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 100.w,
                  height: 20.w,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(AppImagePath.recommend_price_bg),
                    ),
                  ),
                  child: TextView(
                    text: "${model.unitPrice ?? 0}金币/1分钟",
                    color: const Color(0xff3da4e4),
                    fontSize: 12.w,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                Image.asset(
                  AppImagePath.recommend_type_on_line,
                  width: 112.w,
                  height: 34.w,
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  PagedGridView _buildItemListView() {
    return PagedGridView<int, AnchorInfoModel>(
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      addAutomaticKeepAlives: true,
      pagingController: controller.pageController,
      builderDelegate: PagedChildBuilderDelegate(
        itemBuilder: (context, item, index) => _buildItemCell(item, index),
        noMoreItemsIndicatorBuilder: (_) => const SizedBox.shrink(),
        noItemsFoundIndicatorBuilder: (_) => const NoData(),
        firstPageProgressIndicatorBuilder: (context) =>
            const BaseLoadingWidget(),
        newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
      ),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 1,
          mainAxisSpacing: 12.w,
          crossAxisSpacing: 12.w,
          childAspectRatio: (Get.width - 14.w * 2) / 96.w),
    );
  }

  @override
  Widget build(BuildContext context) {
    return controller.obx(
      (_) => Container(
        decoration: const BoxDecoration(
            image: DecorationImage(
                image: AssetImage(AppImagePath.recommend_rc_bg))),
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              _buildHeader(),
              12.verticalSpaceFromWidth,
              Expanded(
                child: _buildItemListView(),
              ),
              ..._buildBottomRest(),
            ],
          ),
        ),
      ),
    );
  }
}
