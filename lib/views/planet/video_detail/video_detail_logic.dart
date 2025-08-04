import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:live_app/components/diolog/loading/loading_view.dart';
import 'package:live_app/components/easy_toast.dart';
import 'package:live_app/model/play/video_detail_model.dart';
import 'package:live_app/model/video_base_model.dart';
import 'package:live_app/utils/enum.dart';
import 'package:live_app/utils/initAdvertisementInfo.dart';
import 'package:live_app/utils/utils.dart';
import 'package:live_app/views/planet/video_detail/views/buy_video_confirm_dialog.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';

import '../../../http/api/api.dart';
import '../../../model/comment/comment_dynamic_model.dart';
import '../../../services/user_service.dart';
import '../../../utils/dialog_utils.dart';
import '../../../utils/logger.dart';
import 'video_detail_state.dart';

class VideoDetailLogic extends GetxController
    with GetTickerProviderStateMixin, StateMixin {
  final VideoDetailState state = VideoDetailState();

  Rx<VideoDetail> video = VideoDetail.fromJson({}).obs;
  RxList<VideoBaseModel> guessLikeItems = <VideoBaseModel>[].obs;
  RxBool playerInitialized = false.obs;

  VideoController? playerVC;
  Player? player;
  StreamSubscription<bool>? _completePosSubs;

  ///刷新
  void _updateUI() => update();

  ///预览图或者广告图
  RxList<dynamic> ads = <dynamic>[].obs;

  // bool get isEmpty => video.value.videoId == VideoDetail.fromJson({}).videoId;

  @override
  void onInit() {
    state.tabController = TabController(length: state.tabs.length, vsync: this);
    state.videoId = Get.arguments;
    fetchVideoDetailById(state.videoId);
    super.onInit();
  }

  @override
  void dispose() {
    logger.d('dispose release memory >>>>>> ');
    _completePosSubs?.cancel();
    player?.dispose();
    super.dispose();
  }

  void _resetAllBeforePlay() {
    playerInitialized.value = false;
  }

  fetchVideoDetailById(int videoId) async {
    _resetAllBeforePlay();
    Get.find<UserService>().updateAll();
    change(null, status: RxStatus.loading());
    final resp = await Api.fetchVideoDetailById(videoId: videoId);
    ads.clear();
    if (resp == null) {
      change(null, status: RxStatus.error());
      return;
    }
    if (resp.preImgs.isNotEmpty) ads.addAll(resp.preImgs);
    ads.addAll(initSequenceAdvertisementInfo(AdPlaceNameEnum.MULTIPLE_ICONS));

    _getGuessLikeList(videoId: videoId);
    change(null, status: RxStatus.success());
    video.value = resp;
    video.refresh();
    _changePlayPath(resp.playerPath);
  }

  _changePlayPath(String videoURL) async {
    if (player == null) {
      _initPlayController(videoURL);
    } else {
      _reportHistory();
      await player?.pause();
      await player?.stop();
      player?.open(Media(videoURL)).then((___) {
        playerInitialized.value = true;
      });
    }
  }

  ///初始化播放器
  _initPlayController(String videoURL) {
    logger.d("playPath:>>>>$videoURL");
    final config = PlayerConfiguration(
      muted: false, //web下静音可以实现自动播放
      title: '',
      osc: true,
      ready: () {
        playerInitialized.value = true;
      },
    );
    player = Player(configuration: config);
    playerVC = VideoController(player!);
    player!.open(Media(videoURL));
    _addVideoListeners();
  }

  ///添加监听器
  void _addVideoListeners() {
    ///当前进度信息
  }

  ///猜你喜欢
  _getGuessLikeList({required int videoId}) async {
    final items = await Api.fetchGuessLikeVideoList(videoId: videoId);
    if (items != null) {
      guessLikeItems.assignAll(items);
    }
  }

  ///卸载定时器和监听器
  void _unLoadSubscriptions() {
    _completePosSubs?.cancel();
  }

  @override
  void onClose() {
    _unLoadSubscriptions();
    _reportHistory();

    super.onClose();
  }

  ///上报观影记录
  _reportHistory() async {
    if (player == null || isEmpty(video.value) || !playerInitialized.value) {
      return;
    }
    if (video.value.canWatch == false) return;
    final currentSeconds = player!.state.position.inSeconds;
    if (currentSeconds < 5) return;
    final duration = video.value.playTime ?? 0;
    final videoId = video.value.videoId ?? 0;
    //上报
    await Api.uploadWatchRc(
        duration: duration,
        lookType: _lookType(),
        videoId: videoId,
        progress: currentSeconds);
  }

  ///点赞和取消点赞
  toggleLikeVideo() async {
    final resp = await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          final videoId = video.value.videoId ?? 0;
          final like = video.value.like ?? false;
          final resp = Api.communityPraise2(dynamicId: videoId, isLike: like);
          return resp;
        });
    if (resp) {
      video.update((data) {
        if (data != null) {
          data.like = !data.like!;
          if (data.like == true) {
            data.fakeLikes = data.fakeLikes! + 1;
          } else {
            data.fakeLikes = data.fakeLikes! - 1;
          }
        }
      });
      video.refresh();
    }
  }

// 购买
  buyAction() async {
    if (isEmpty(video.value.videoId)) return;
    final detail = video.value;
    final ok = Get.find<UserService>().checkGold(detail.price!);
    if (!ok) {
      DialogUtils.showGoldNotEnoughDialog();
      return;
    }
    BuyVideoConfirmDialog(
      price: detail.price ?? 0,
      diamond: detail.price ?? 0,
      ensureAction: () async {
        final resp = await LoadingView.singleton.wrap(
            context: Get.context!,
            asyncFunction: () async {
              final r = await Api.buyVideoAction(videoId: detail.videoId!);
              return r;
            });
        if (resp == true) {
          EasyToast.show("恭喜您，购买成功!");
          fetchVideoDetailById(detail.videoId!);
          Get.find<UserService>().updateAPIAssetsInfo();
          Get.back();
        }
      },
    ).show();
  }

  ///观看方式 1:免费次数 2：vip观看 3： 金币观看 4：试看
  int _lookType() {
    /////视频类型：0-普通视频 1-VIP视频 2-付费视频
    int n = video.value!.videoType!;
    switch (n) {
      case 0:
        return 1;
      case 1:
        return 2;
      case 2:
        return 3;
      default:
        return 0;
    }
  }

  var page = 1;

  void loadCommentData(bool refresh) {
    if (refresh) {
      page = 1;
    }
    Api.getDynamicCommentList(page, 10, video.value.videoId ?? 0)
        .then((result) {
      page++;
      if (refresh) {
        state.comments.assignAll(result ?? []);
        state.refreshController.finishRefresh();
      } else {
        state.comments.addAll(result ?? []);
        state.refreshController.finishLoad();
      }
    });
  }

  ///评论点赞
  void commentPraise(CommentDynamicModel item) {
    Api.commentPraise(
            commentId: item.commentId ?? 0, isLike: item.isLike == true)
        .then((result) {
      item.isLike = !item.isLike!;
      state.comments.refresh();
    });
  }

  ///发送评论
  void submitComment(String text) {
    if (isEmpty(text)) {
      EasyToast.show('评论内容不能为空');
      return;
    }
    Api.communitySaveComment(video.value.videoId ?? 0, text,
            parentId: state.replyItem.value?.commentId)
        .then((result) {
      loadCommentData(true);
      state.textEditingController.clear();
      state.inputFocus.unfocus();
      final UserService userService = Get.find();
      EasyToast.show(userService.isVipMax ? '评论成功' : '评论成功，请等待审核');
    });
  }

  void loadChildData(CommentDynamicModel item) {
    Api.getDynamicCommentList(1, 100, video.value.videoId ?? 0,
            parentId: "${item.commentId ?? 0}")
        .then((result) {
      item.replys = result ?? [];
      item.expand = true;
      state.comments.refresh();
    });
  }

  void dynamicLike() {
    if (isEmpty(video.value.videoId)) return;
    Api.communityPraise2(
            dynamicId: state.videoId, isLike: video.value.like == true)
        .then((result) {
      video.value.like = video.value.like == false;
      video.refresh();
    });
  }
}
