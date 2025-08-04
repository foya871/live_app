import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/components/diolog/dialog.dart';
import 'package:live_app/components/image_view.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/routes/routes.dart';
import 'package:live_app/services/app_service.dart';
import 'package:live_app/utils/ad_jump.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/views/planet/ai/tab_child/gif_video/gif_video_page.dart';
import 'package:live_app/views/planet/ai/tab_child/picture_change_face/picture_change_face_page.dart';
import 'package:live_app/views/planet/ai/tab_child/pictures_removal_clothes/pictures_removal_clothes_page.dart';
import 'package:live_app/views/planet/ai/tab_child/video_change_face/video_change_face_page.dart';
import 'package:live_app/views/planet/ai/tab_child/video_removal_clothes/video_removal_clothes_page.dart';

import '../../../assets/app_color.dart';
import '../../../components/tab_bar_indicator/easy_fixed_indicator.dart';

class AiHomePage extends StatefulWidget {
  const AiHomePage({super.key});

  @override
  State<AiHomePage> createState() => _AiHomePageState();
}

class _AiHomePageState extends State<AiHomePage>
    with SingleTickerProviderStateMixin {
  late TabController tabController;

  List<Tab> tabs = const [
    Tab(text: "图片换脸"),
    Tab(text: "视频换脸"),
    Tab(text: "图片去衣"),
    Tab(text: "视频去衣"),
    Tab(text: "GIF视频"),
  ];

  @override
  void initState() {
    tabController = TabController(length: tabs.length, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.color_FEFEFE,
      appBar: _buildAppBar(),
      body: TabBarView(
        controller: tabController,
        children: [
          const PictureChangeFacePage().keepAlive,
          const VideoChangeFacePage().keepAlive,
          const PicturesRemovalClothesPage().keepAlive,
          const VideoRemovalClothesPage().keepAlive,
          const GifVideoPage().keepAlive,
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: _buildFloatingTips(),
    );
  }

  _buildAppBar() {
    return AppBar(
      backgroundColor: AppColor.white,
      shadowColor: AppColor.transparent,
      foregroundColor: AppColor.transparent,
      centerTitle: true,
      title: const Text('AI定制'),
      flexibleSpace: const FlexibleSpaceBar(
        background: ImageView(src: AppImagePath.app_default_appbar_bg),
      ),
      actions: [
        IconButton(
            onPressed: () => Get.toNamed(Routes.aiRecord),
            icon: ImageView(
              src: AppImagePath.ai_recoed,
              width: 24.w,
              height: 24.w,
            )),
      ],
      bottom: TabBar(
        controller: tabController,
        tabs: tabs,
        isScrollable: false,
        labelColor: AppColor.color_27d4d0,
        labelStyle: TextStyle(fontSize: 14.w),
        unselectedLabelColor: AppColor.color_262626,
        unselectedLabelStyle: TextStyle(fontSize: 14.w),
        dividerHeight: 1,
        dividerColor: AppColor.color_F0F0F0,
        indicator: const EasyFixedIndicator(
          color: AppColor.color_27d4d0,
          height: 3,
          width: 20,
        ),
        labelPadding: EdgeInsets.zero,
        padding: EdgeInsets.zero,
      ),
    );
  }

  ///温馨提示
  _buildFloatingTips() {
    return Image.asset(
      AppImagePath.ai_kind_tips,
      width: 34.w,
      height: 70.w,
    ).marginBottom(100.w).onTap(() {
      final style = TextStyle(fontSize: 12.w, color: AppColor.color_979797);
      final redStyle = style.copyWith(color: AppColor.color_27d4d0);
      showAlertDialog(
        context,
        title: '温馨提示',
        content: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('1.订单超过12个小时未处理请及时联系在线客服进行解决', style: style),
            Text('2.去衣效果不理想，超过两次重绘将在第二次进行人工去衣，人工会在48小时内给您制作完成', style: style),
            Text('3.专属定制AI换脸长视频请联系在线客服', style: redStyle),
            Text('4.专属定制视频去衣请联系在线客服', style: redStyle),
            Text('5.有其他问题欢迎联系在线客服，我们会在第一时间进行处理', style: style),
          ].joinHeight(10.w),
        ),
        leftText: '在线客服',
        onLeftButton: () => kOnLineService(),
        rightText: '明白了',
      );
    });
  }
}
