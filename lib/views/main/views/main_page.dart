import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lazy_load_indexed_stack/lazy_load_indexed_stack.dart';
import 'package:live_app/views/chat/common/chat_unread_count_badge.dart';

import '../../../components/navigation_bar/easy_bottom_navigation_bar.dart';
import '../../../generate/app_image_path.dart';
import '../../chat/views/chat_page.dart';
import '../../community/community_page.dart';
import '../../mine/mine_page.dart';
import '../../recommend/recommend_page.dart';
import '../controllers/main_controller.dart';

class MainPage extends GetView<MainController> {
  const MainPage({super.key});

  BottomNavigationBarItem _buildBarItem({
    required String label,
    required String icon,
    required String activeIcon,
    int? unreadCount,
  }) {
    Widget iconWidget = Image.asset(icon, width: 26.w, height: 26.w);
    Widget activeIconWidget =
        Image.asset(activeIcon, width: 26.w, height: 26.w);
    if (unreadCount != null) {
      iconWidget = ChatUnreadCountBadge.count(
        count: unreadCount,
        child: iconWidget,
      );
      activeIconWidget = ChatUnreadCountBadge.count(
        count: unreadCount,
        child: activeIconWidget,
      );
    }
    return BottomNavigationBarItem(
      label: label,
      icon: iconWidget,
      activeIcon: activeIconWidget,
    );
  }

  Widget _buildTabbar() {
    return EasyBottomNavigationBar.common(
      currentIndex: controller.currentIndex.value,
      onTap: controller.changeMainTabIndex,
      items: [
        _buildBarItem(
          label: '首页',
          icon: AppImagePath.tabbar_t1,
          activeIcon: AppImagePath.tabbar_t1_y,
        ),
        // _buildBarItem(
        //   label: '推荐',
        //   icon: AppImagePath.tabbar_t2,
        //   activeIcon: AppImagePath.tabbar_t2_y,
        // ),
        _buildBarItem(
          label: '广场',
          icon: AppImagePath.tabbar_t3,
          activeIcon: AppImagePath.tabbar_t3_y,
        ),
        _buildBarItem(
          label: '消息',
          unreadCount: controller.chatTotalUnread.value,
          icon: AppImagePath.tabbar_t4,
          activeIcon: AppImagePath.tabbar_t4_y,
        ),
        _buildBarItem(
          label: '我的',
          icon: AppImagePath.tabbar_t5,
          activeIcon: AppImagePath.tabbar_t5_y,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      bottom: kIsWeb,
      child: Scaffold(
        body: Stack(
          children: [
            Positioned.fill(
              child: Obx(
                () => LazyLoadIndexedStack(
                  index: controller.currentIndex.value,
                  preloadIndexes: const [0],
                  children: const [
                    /**首页 广场 信息 我的 */
                    // PlanetPage(),
                    RecommendPage(),
                    CommunityPage(),
                    ChatPage(),
                    MinePage(),
                  ],
                ),
              ),
            ),
          ],
        ),
        bottomNavigationBar: Obx(() {
          if (kIsWeb) {
            return Container(
              color: Colors.white,
              padding: const EdgeInsets.only(bottom: 20),
              child: _buildTabbar(),
            );
          }
          return _buildTabbar();
        }),
      ),
    );
  }
}
