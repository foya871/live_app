/*
 * @Author: wangdazhuang
 * @Date: 2025-01-15 18:39:28
 * @LastEditTime: 2025-03-11 21:04:56
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /live_app/lib/views/main/bindings/main_bindings.dart
 */
import 'package:get/get.dart';
import 'package:live_app/views/chat/controllers/chat_page_controller.dart';
import 'package:live_app/views/community/community_page_controller.dart';
import 'package:live_app/views/recommend/recommend_page_controller.dart';

import '../../mine/mine_page_controller.dart';
import '../../recommend/rc_view_controller.dart';
import '../controllers/main_controller.dart';

class MainBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MainController>(() => MainController());

    //推荐
    Get.lazyPut<RecommendPageController>(() => RecommendPageController());

    ///首页
    Get.lazyPut<RcViewController>(() => RcViewController());
    //广场
    Get.lazyPut<CommunityPageController>(() => CommunityPageController());
    //消息
    Get.lazyPut<ChatPageController>(() => ChatPageController());
    //我的
    Get.lazyPut<MinePageController>(() => MinePageController());
  }
}
