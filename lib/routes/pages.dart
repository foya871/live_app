/*
 * @Author: wangdazhuang
 * @Date: 2024-08-16 16:31:12
 * @LastEditTime: 2025-02-21 19:26:21
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /live_app/lib/routes/pages.dart
 */
import 'package:get/get.dart';
import 'package:live_app/components/image_viewer/image_viewer_controller.dart';
import 'package:live_app/components/image_viewer/image_viewer_page.dart';
import 'package:live_app/launch_page.dart';
import 'package:live_app/routes/routes.dart';
import 'package:live_app/views/chat/bindings/chat_conversation_info_page_bindings.dart';
import 'package:live_app/views/chat/bindings/chat_group_member_list_page_bindings.dart';
import 'package:live_app/views/chat/bindings/chat_red_envelope_detail_page_bindings.dart';
import 'package:live_app/views/chat/bindings/chat_red_envelope_record_page_bindings.dart';
import 'package:live_app/views/chat/views/chat_conversation_info_page.dart';
import 'package:live_app/views/chat/views/chat_group_member_list_page.dart';
import 'package:live_app/views/chat/views/chat_red_envelope_detail_page.dart';
import 'package:live_app/views/chat/views/chat_red_envelope_record_page.dart';
import 'package:live_app/views/community/feedback/feedback_page.dart';
import 'package:live_app/views/community/feedback/feedback_page_controller.dart';
import 'package:live_app/views/community/release/community_release_page.dart';
import 'package:live_app/views/community/release/community_release_page_controller.dart';
import 'package:live_app/views/community/release/community_release_topic_page.dart';
import 'package:live_app/views/community/release/community_release_topic_page_controller.dart';
import 'package:live_app/views/community/topic/topic_classify_page.dart';
import 'package:live_app/views/community/topic/topic_classify_page_controller.dart';
import 'package:live_app/views/community/topic/topic_detail_page.dart';
import 'package:live_app/views/community/topic/topic_detail_page_controller.dart';
import 'package:live_app/views/main/bindings/main_bindings.dart';
import 'package:live_app/views/main/views/main_page.dart';
import 'package:live_app/views/mine/anchor_center/anchor_center_page.dart';
import 'package:live_app/views/mine/anchor_center/anchor_center_page_controller.dart';
import 'package:live_app/views/mine/anchor_center/apply_anchor/apply_anchor_page.dart';
import 'package:live_app/views/mine/anchor_center/call_record/call_record_page.dart';
import 'package:live_app/views/mine/anchor_center/create_fan_group/create_fan_group_page.dart';
import 'package:live_app/views/mine/anchor_center/gift/gift_page.dart';
import 'package:live_app/views/mine/anchor_center/message_group/message_group_page.dart';
import 'package:live_app/views/mine/anchor_center/popular_anchor/popular_anchor_page.dart';
import 'package:live_app/views/mine/anchor_center/popular_anchor/popular_anchor_page_controller.dart';
import 'package:live_app/views/mine/anchor_center/start_live/start_live_page.dart';
import 'package:live_app/views/mine/business_cooperation/business_cooperation_page.dart';
import 'package:live_app/views/mine/business_cooperation/business_cooperation_page_controller.dart';
import 'package:live_app/views/mine/edit_userinfo/edit_userinfo_page.dart';
import 'package:live_app/views/mine/edit_userinfo/edit_userinfo_page_controller.dart';
import 'package:live_app/views/mine/edit_userinfo/user_tag_page.dart';
import 'package:live_app/views/mine/fans_page/fans_page.dart';
import 'package:live_app/views/mine/fans_page/fans_page_controller.dart';
import 'package:live_app/views/mine/history/bindings/mine_record_page_binding.dart';
import 'package:live_app/views/mine/history/mine_history_page.dart';
import 'package:live_app/views/mine/my_home/my_home_binding.dart';
import 'package:live_app/views/mine/my_home/my_home_page.dart';
import 'package:live_app/views/mine/my_like/bindings/my_like_page_binding.dart';
import 'package:live_app/views/mine/my_like/my_like_page.dart';
import 'package:live_app/views/mine/official_group/official_group_page.dart';
import 'package:live_app/views/mine/official_group/official_group_page_controller.dart';
import 'package:live_app/views/mine/redeem_code/redeem_code_page.dart';
import 'package:live_app/views/mine/redeem_code/redeem_code_page_controller.dart';
import 'package:live_app/views/mine/setting/setting_page.dart';
import 'package:live_app/views/mine/setting/setting_page_controller.dart';
import 'package:live_app/views/mine/share/agent/agent_page.dart';
import 'package:live_app/views/mine/share/agent/agent_page_controller.dart';
import 'package:live_app/views/mine/share/share_record/share_record_binding.dart';
import 'package:live_app/views/mine/share/share_record/share_record_page.dart';
import 'package:live_app/views/mine/sign_in/check_in_page.dart';
import 'package:live_app/views/mine/sign_in/check_in_page_controller.dart';
import 'package:live_app/views/mine/sign_in/reward_details/reward_details_page.dart';
import 'package:live_app/views/mine/sign_in/reward_details/reward_details_page_controller.dart';
import 'package:live_app/views/mine/system_notice_page/system_notice_detail_page.dart';
import 'package:live_app/views/mine/system_notice_page/system_notice_detail_page_controller.dart';
import 'package:live_app/views/mine/system_notice_page/system_notice_page.dart';
import 'package:live_app/views/mine/system_notice_page/system_notice_page_controller.dart';
import 'package:live_app/views/mine/vip_wallet/buy_record_page.dart';
import 'package:live_app/views/mine/vip_wallet/vip_wallet_page_2.dart';
import 'package:live_app/views/mine/visitors/visitors_page.dart';
import 'package:live_app/views/mine/visitors/visitors_page_controller.dart';
import 'package:live_app/views/planet/ai/record/record_page.dart';
import 'package:live_app/views/planet/ai/tab_child/gif_video/gif_video_page_controller.dart';
import 'package:live_app/views/planet/ai/tab_child/picture_change_face/picture_change_face_page_controller.dart';
import 'package:live_app/views/planet/ai/tab_child/pictures_removal_clothes/pictures_removal_clothes_page_controller.dart';
import 'package:live_app/views/planet/ai/tab_child/video_change_face/video_change_face_page_controller.dart';
import 'package:live_app/views/planet/daily_recommend/daily_recommend_binding.dart';
import 'package:live_app/views/planet/daily_recommend/daily_recommend_page.dart';
import 'package:live_app/views/planet/daily_recommend/day_recommend/day_recommend_binding.dart';
import 'package:live_app/views/planet/daily_recommend/day_recommend/day_recommend_page.dart';
import 'package:live_app/views/planet/emote_detail/emote_detail_binding.dart';
import 'package:live_app/views/planet/emote_detail/emote_detail_page.dart';
import 'package:live_app/views/planet/emote_group/emote_group_binding.dart';
import 'package:live_app/views/planet/emote_group/emote_group_page.dart';
import 'package:live_app/views/planet/post_detail/post_detail_binding.dart';
import 'package:live_app/views/planet/post_detail/post_detail_page.dart';
import 'package:live_app/views/planet/post_list/post_list_binding.dart';
import 'package:live_app/views/planet/post_list/post_list_page.dart';
import 'package:live_app/views/planet/search/search_home_page.dart';
import 'package:live_app/views/planet/search/search_home_page_controller.dart';
import 'package:live_app/views/planet/search/search_result_page.dart';
import 'package:live_app/views/planet/search/search_result_page_controller.dart';
import 'package:live_app/views/planet/user_home/user_home_binding.dart';
import 'package:live_app/views/planet/user_home/user_home_page.dart';
import 'package:live_app/views/planet/video_detail/tag_video/tag_video_page.dart';
import 'package:live_app/views/planet/video_detail/tag_video/tag_video_page_controller.dart';
import 'package:live_app/views/planet/video_detail/video_detail_binding.dart';
import 'package:live_app/views/recommend/rc_type_page.dart';
import 'package:live_app/views/recommend/rc_type_page_controller.dart';

import '../components/no_signal/no_net_work_page.dart';
import '../components/no_signal/no_signal.dart';
import '../utils/common_player/common_player_page.dart';
import '../utils/common_player/common_video_play_controller.dart';
import '../views/mine/anchor_center/apply_anchor/apply_anchor_page_controller.dart';
import '../views/mine/anchor_center/call_record/call_record_page_controller.dart';
import '../views/mine/anchor_center/create_fan_group/create_fan_group_page_controller.dart';
import '../views/mine/anchor_center/gift/gift_page_controller.dart';
import '../views/mine/anchor_center/income_record/income_record_page.dart';
import '../views/mine/anchor_center/income_record/income_record_page_controller.dart';
import '../views/mine/anchor_center/message_group/message_group_page_controller.dart';
import '../views/mine/anchor_center/start_live/start_live_page_controller.dart';
import '../views/mine/anchor_center/withdraw/withdraw_page.dart';
import '../views/mine/anchor_center/withdraw/withdraw_page_controller.dart';
import '../views/mine/vip_wallet/buy_record_page_controller.dart';
import '../views/mine/vip_wallet/vip_wallet_page_2_controller.dart';
import '../views/planet/ai/ai_home_page.dart';
import '../views/planet/ai/record/tab_child_record_page_controller.dart';
import '../views/planet/ai/tab_child/video_removal_clothes/video_removal_clothes_page_controller.dart';
import '../views/planet/pairing/pairing_page.dart';
import '../views/planet/video_detail/video_detail_page.dart';

class Pages {
  Pages._();

  static final pages = [
    GetPage(name: Routes.no_net_work, page: () => const NoNetWorkPage()),
    GetPage(name: Routes.noSignal, page: () => const NoSignalPage()),
    GetPage(name: Routes.launch, page: () => const LaunchPage()),
    GetPage(
      name: Routes.main,
      page: () => const MainPage(),
      binding: MainBindings(),
    ),
    ...planet, //星球
    ...recommend, //推荐
    ...community, //广场
    ...message, //消息
    ...mine, //我的
    GetPage(
      name: Routes.recommend_type,
      page: () => const RcTypePage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => RcTypePageController());
      }),
    ),
    GetPage(
      name: Routes.commonPlayer,
      page: () => const CommonPlayerPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<CommonVideoPlayerController>(
            () => CommonVideoPlayerController());
      }),
    ),
  ];

  /// >>>>>>>>>>>>>>>>>>星球相关>>>>>>>>>>>>>>>>
  static final planet = <GetPage>[
    GetPage(
      name: Routes.pairing,
      page: () => const PairingPage(),
    ),
    GetPage(
      name: Routes.post_list,
      page: () => const PostListPage(),
      binding: PostListBinding(),
    ),
    GetPage(
      name: Routes.post_detail,
      page: () => PostDetailPage(),
      binding: PostDetailBinding(),
    ),
    GetPage(
      name: Routes.daily_recommend,
      page: () => const DailyRecommendPage(),
      binding: DailyRecommendBinding(),
    ),
    GetPage(
      name: Routes.emote_group,
      page: () => const EmoteGroupPage(),
      binding: EmoteGroupBinding(),
    ),
    GetPage(
      name: Routes.emote_detail,
      page: () => const EmoteDetailPage(),
      binding: EmoteDetailBinding(),
    ),
    GetPage(
      name: Routes.day_recommend,
      page: () => const DayRecommendPage(),
      binding: DayRecommendBinding(),
    ),
    GetPage(
      name: Routes.video_detail,
      page: () => const VideoDetailPage(),
      binding: VideoDetailBinding(),
    ),
    GetPage(
      name: Routes.user_home,
      page: () => const UserHomePage(),
      binding: UserHomeBinding(),
    ),

    ///AI
    GetPage(
      name: Routes.aiHome,
      page: () => const AiHomePage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => PictureChangeFacePageController());
        Get.lazyPut(() => VideoChangeFacePageController());
        Get.lazyPut(() => PicturesRemovalClothesPageController());
        Get.lazyPut(() => VideoRemovalClothesPageController());
        Get.lazyPut(() => GifVideoPageController());
      }),
    ),
    GetPage(
      name: Routes.aiRecord,
      page: () => const RecordPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => TabChildRecordPageController());
      }),
    ),

    ///搜索
    GetPage(
      name: Routes.searchHome,
      page: () => const SearchHomePage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => SearchHomePageController());
      }),
    ),
    GetPage(
      name: Routes.searchResult,
      page: () => const SearchResultPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => SearchResultPageController());
      }),
    ),
    GetPage(
      name: Routes.tagVideo,
      page: () => const TagVideoPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => TagVideoPageController());
      }),
    ),
  ];

  /// <<<<<<<<<<<<<<<<<<<星球相关<<<<<<<<<<<<<<<<

  /// >>>>>>>>>>>>>>>>>>推荐相关>>>>>>>>>>>>>>>>
  static final recommend = <GetPage>[];

  /// <<<<<<<<<<<<<<<<<<<推荐相关<<<<<<<<<<<<<<<<

  /// >>>>>>>>>>>>>>>>>>动态相关>>>>>>>>>>>>>>>>
  static final community = <GetPage>[
    GetPage(
      name: Routes.feedback,
      page: () => const FeedbackPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => FeedbackPageController());
      }),
    ),
    GetPage(
      name: Routes.topicClassify,
      page: () => const TopicClassifyPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => TopicClassifyPageController());
      }),
    ),
    GetPage(
      name: Routes.topicDetail,
      page: () => const TopicDetailPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => TopicDetailPageController());
      }),
    ),
    GetPage(
      name: Routes.communityRelease,
      page: () => const CommunityReleasePage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => CommunityReleasePageController());
      }),
    ),
    GetPage(
      name: Routes.communityTopicRelease,
      page: () => const CommunityReleaseTopicPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => CommunityReleaseTopicPageController());
      }),
    ),
    GetPage(
      name: Routes.imageViewer,
      page: () => const ImageViewer(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => ImageViewerController());
      }),
    ),
  ];

  /// <<<<<<<<<<<<<<<<<<<动态相关<<<<<<<<<<<<<<<<

  /// >>>>>>>>>>>>>>>>>>消息相关>>>>>>>>>>>>>>>>
  static final message = <GetPage>[
    GetPage(
      name: Routes.chatInfo,
      page: () => const ChatConversationInfoPage(),
      binding: ChatConversationInfoPageBindings(),
    ),
    GetPage(
      name: Routes.chatRedEnvelopDetail,
      page: () => const ChatRedEnvelopeDetailPage(),
      binding: ChatRedEnvelopeDetailPageBindings(),
    ),
    GetPage(
      name: Routes.chatRedEnvelopRecord,
      page: () => const ChatRedEnvelopeRecordPage(),
      binding: ChatRedEnvelopeRecordPageBindings(),
    ),
    GetPage(
      name: Routes.chatGroupMemberList,
      page: () => const ChatGroupMemberListPage(),
      binding: ChatGroupMemberListPageBindings(),
    ),
  ];

  /// <<<<<<<<<<<<<<<<<<<消息相关<<<<<<<<<<<<<<<<

  /// >>>>>>>>>>>>>>>>>>我的相关>>>>>>>>>>>>>>>>
  static final mine = <GetPage>[
    ///vip钱包
    GetPage(
      name: Routes.vip,
      page: () => const VipWalletPage2(),
      // page: () => const VipWalletPage(),
      binding: BindingsBuilder(() {
        // Get.lazyPut(() => VipWalletPageController());
        Get.lazyPut(() => VipWalletPage2Controller());
      }),
    ),

    GetPage(
      name: Routes.fans,
      page: () => FansPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => FansPageController());
      }),
    ),
    GetPage(
      name: Routes.systemNotification,
      page: () => const SystemNoticePage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => SystemNoticePageController());
      }),
    ),
    GetPage(
      name: Routes.systemNotificationDetail,
      page: () => const SystemNoticeDetailPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => SystemNoticeDetailPageController());
      }),
    ),

    GetPage(
      name: Routes.editUserinfo,
      page: () => const EditUserinfoPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => EditUserinfoPageController());
      }),
    ),
    GetPage(
      name: Routes.userTag,
      page: () => const UserTagPage(),
    ),

    GetPage(
      name: Routes.officialGroup,
      page: () => const OfficialGroupPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => OfficialGroupPageController());
      }),
    ),
    GetPage(
      name: Routes.businessCooperation,
      page: () => const BusinessCooperationPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => BusinessCooperationController());
      }),
    ),
    GetPage(
      name: Routes.checkIn,
      page: () => const CheckInPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => CheckInPageController());
      }),
    ),
    GetPage(
      name: Routes.rewardDetails,
      page: () => const RewardDetailsPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => RewardDetailsPageController());
      }),
    ),
    GetPage(
      name: Routes.mineRecord,
      page: () => MineHistoryPage(),
      binding: MineRecordPageBinding(),
    ),
    GetPage(
      name: Routes.myLike,
      page: () => MyLikePage(),
      binding: MyLikePageBinding(),
    ),
    GetPage(
      name: Routes.shareRecord,
      page: () => const ShareRecordPage(),
      binding: ShareRecordBinding(),
    ),
    GetPage(
      name: Routes.share,
      page: () => const AgentPage(),
      binding: BindingsBuilder(() {
        // Get.lazyPut(() => SharePageController());
        Get.lazyPut(() => AgentPageController());
        // Get.lazyPut(() => ShareRecordPageController());
      }),
    ),

    ///兑换码
    GetPage(
      name: Routes.redeemCode,
      page: () => const RedeemCodePage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => RedeemCodePageController());
      }),
    ),

    GetPage(
      name: Routes.setting,
      page: () => const SettingPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => SettingPageController());
      }),
    ),
    GetPage(
      name: Routes.visitors,
      page: () => const VisitorsPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => VisitorsPageController());
      }),
    ),
    GetPage(
      name: Routes.my_home,
      page: () => const MyHomePage(),
      binding: MyHomeBinding(),
    ),

    ///VIP金币购买记录
    GetPage(
      name: Routes.vipGoldRecord,
      page: () => const BuyRecordPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => BuyRecordPageController());
      }),
    ),

    ///主播中心
    GetPage(
      name: Routes.anchorCenter,
      page: () => const AnchorCenterPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => AnchorCenterPageController());
      }),
    ),
    GetPage(
      name: Routes.anchorApply,
      page: () => const ApplyAnchorPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => ApplyAnchorPageController());
      }),
    ),
    GetPage(
      name: Routes.anchorCallHistory,
      page: () => const CallRecordPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => CallRecordPageController());
      }),
    ),
    GetPage(
      name: Routes.anchorMessageGroup,
      page: () => const MessageGroupPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => MessageGroupPageController());
      }),
    ),
    GetPage(
      name: Routes.anchorCreateFanGroup,
      page: () => const CreateFanGroupPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => CreateFanGroupPageController());
      }),
    ),
    GetPage(
      name: Routes.anchorStartLive,
      page: () => const StartLivePage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => StartLivePageController());
      }),
    ),
    GetPage(
      name: Routes.anchorIncomeRecord,
      page: () => const IncomeRecordPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => IncomeRecordPageController());
      }),
    ),
    GetPage(
      name: Routes.anchorWithdraw,
      page: () => const WithdrawPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => WithdrawPageController());
      }),
    ),
    GetPage(
      name: Routes.anchorGiftWall,
      page: () => const GiftPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => GiftPageController());
      }),
    ),
    GetPage(
      name: Routes.anchorPopularity,
      page: () => const PopularAnchorPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => PopularAnchorPageController());
      }),
    ),
  ];

  /// <<<<<<<<<<<<<<<<<<<我的相关<<<<<<<<<<<<<<<<
}
