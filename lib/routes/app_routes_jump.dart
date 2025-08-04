import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tencent_cloud_chat_common/tencent_cloud_chat.dart';
import 'package:tencent_cloud_chat_plus/tencent_cloud_chat_plus.dart';

import '../app.dart';
import '../components/easy_toast.dart';
import '../model/anchor/sex_type_model.dart';
import '../model/chat/chat_models.dart';
import '../services/user_service.dart';
import '../tencent_cloud/tencent_cloud_chat_extenstion.dart';
import '../views/main/controllers/main_controller.dart';
import 'routes.dart';

///APP 带参数跳转 商城

extension AppRoutesJump on GetInterface {
  ///
  offHome([int tab = MainController.homeIndex]) =>
      Get.offNamed(Routes.main, arguments: {'tab': tab});

  toVip() => toNamed(Routes.vip, arguments: {'tabInitIndex': 0});

  toWallet() => toNamed(Routes.vip, arguments: {'tabInitIndex': 1});

  toFans(int page) => toNamed(Routes.fans, arguments: {'tabInitIndex': page});

  toTopicDetail({required String topic}) => toNamed(
        Routes.topicDetail,
        parameters: {
          'topic': topic,
        },
      );

  toImageViewer(List<String> images, {int? currentIndex}) => toNamed(
        Routes.imageViewer,
        arguments: images,
        parameters: currentIndex != null
            ? {
                "index": currentIndex.toString(),
              }
            : {},
      );

  toChatConversationInfo(V2TimConversation conversation) => toNamed(
        Routes.chatInfo,
        arguments: conversation,
      );

  toChatGroupMemberList(String tencentGroupID) => toNamed(
        Routes.chatGroupMemberList,
        arguments: tencentGroupID,
      );

  toChatPrivateMessage(int userId, {BuildContext? context}) async {
    if (userId == find<UserService>().user.userId) {
      EasyToast.show('不能和自己聊天哦');
      return;
    }
    final poped = MainApp.customNavigatorObserver.popUntilIfNotTencentMessage();
    if (poped) {
      // 必须等到上一个message彻底销毁，push新的才不会报错
      await Future.delayed(const Duration(milliseconds: 350));
    }
    TencentCloudChatPlusUtils.navigator.toMessageC2C(
      userId.tencentUserID,
      context: context ?? Get.context!,
    );
  }

  toChatGroupMessage(String tencentGroupID, {BuildContext? context}) async {
    final poped = MainApp.customNavigatorObserver.popUntilIfNotTencentMessage();
    if (poped) {
      // 必须等到上一个message彻底销毁，push新的才不会报错
      await Future.delayed(const Duration(milliseconds: 350));
    }
    TencentCloudChatPlusUtils.navigator.toMessageGroup(
      tencentGroupID,
      context: context ?? Get.context!,
    );
  }

  toChatRedEnvelopeDetailById(String reId) =>
      toNamed(Routes.chatRedEnvelopDetail, arguments: {'reId': reId});

  toChatRedEnvelopeDetailByModel(RedEnvelopeInfoResp model) =>
      toNamed(Routes.chatRedEnvelopDetail, arguments: {'model': model});

  ///Ta人主页
  toUserMainHome(int userId) => toNamed(
        Routes.user_home,
        arguments: userId,
      );

  ///Ta人主页
  offUserMainHome(int userId) => offNamed(
        Routes.user_home,
        arguments: userId,
      );

  ///我的主页
  toMyHome() => toNamed(
        Routes.my_home,
        arguments: Get.find<UserService>().user.userId ?? 0,
      );

  toSearchResult(String keyWord) => toNamed(
        Routes.searchResult,
        arguments: keyWord,
      );

  ///帖子详情 树洞/把妹三千/小说/写真/漫画
  toPostDetail(int dynamicId, List<int> ids) => toNamed(
        Routes.post_detail,
        arguments: {"dynamicId": dynamicId, "ids": ids},
        preventDuplicates: false,
      );

  ///游戏详情
  toGameDetail(int dynamicId) => toNamed(
        Routes.game_detail,
        arguments: dynamicId,
      );

  ///推荐类型
  toRcType(List<SexTypeModel> models, int index) =>
      toNamed(Routes.recommend_type,
          arguments: models, parameters: {"index": '$index'});

  ///视频详情
  toVideoDetail(int videoId) =>
      toNamed(Routes.video_detail, arguments: videoId);

  ///每日推荐详情
  todayRecommend(int dynamicId) =>
      toNamed(Routes.day_recommend, arguments: dynamicId);

  ///分享
  toShare() => toNamed(Routes.share);

  ///播放地址播放
  toPlayerByURL({required String url, double? asp}) =>
      toNamed(Routes.commonPlayer,
          arguments: url,
          parameters: asp != null ? {'asp': asp.toString()} : null);

  /// 礼物墙
  toAnchorGiftWall(int? userId) =>
      toNamed(Routes.anchorGiftWall, arguments: userId);
}
