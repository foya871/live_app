abstract class Routes {
  Routes._();

  static const no_net_work = '/no_net_work';
  static const noSignal = '/no_signal';
  static const launch = '/launch';
  static const main = '/home';

  ///>>>>>>>>>>>>>>>>>>>>>planet>>>>>>>>>>>>>>
  static const pairing = '/planet/pairing';
  static const post_list = '/planet/post_list';
  static const post_detail = '/planet/post_detail';
  static const daily_recommend = '/planet/daily_recommend';
  static const emote_group = '/planet/emote_group';
  static const emote_detail = '/planet/emote_detail';
  static const day_recommend = '/planet/day_recommend';
  static const game_detail = '/planet/game_detail';
  static const video_detail = '/planet/video_detail';
  static const user_home = '/planet/user_home';
  static const tagVideo = '/planet/tag_video';

  ///播放地址播放
  static const commonPlayer = '/common_player';

  ///>>>>>>>>>>>>>>>>>>>>>recommend>>>>>>>>>>>>>>

  ///AI
  static const aiHome = '/planet/ai_home';
  static const aiRecord = '/planet/ai_record';

  ///搜索
  static const searchHome = '/planet/search_home';
  static const searchResult = '/planet/search_result';

  ///<<<<<<<<<<<<<<<<<<<<planet<<<<<<<<<<<<<<
  ///>>>>>>>>>>>>>>>>>>>>>recommend>>>>>>>>>>>>>>

  static const recommend_type = '/recommend/type';

  ///<<<<<<<<<<<<<<<<<<<<recommend<<<<<<<<<<<<<<

  /// >>>>>>>>>>>>>>>>>>动态相关>>>>>>>>>>>>>>>>
  static const feedback = '/community/feedback';
  static const topicClassify = '/community/topicClassify';
  static const topicDetail = '/community/topicDetail';
  static const communityRelease = '/community/communityRelease';
  static const communityTopicRelease = '/community/communityTopicRelease';
  static const imageViewer = '/community/imageViewer';

  ///<<<<<<<<<<<<<<<<<<<<动态相关<<<<<<<<<<<<<<

  ///>>>>>>>>>>>>>>>>>>>>>mine>>>>>>>>>>>>>>
  static const vip = '/mine/vip';
  static const fans = '/mine/fans';
  static const systemNotification = '/mine/systemNotification';
  static const systemNotificationDetail = '/mine/systemNotificationDetail';
  static const vipGoldRecord = '/mine/vip_gold_record'; //VIP金币购买记录
  static const editUserinfo = '/mine/edit_userinfo';
  static const userTag = '/mine/user_tag'; //用户标签
  static const checkIn = '/mine/check_in'; //签到
  static const rewardDetails = '/mine/reward_details'; //签到奖励详情
  static const shareRecord = '/mine/shareRecord';
  static const share = '/mine/share'; //我的分享
  static const mineRecord = "/mine/mine_record";
  static const myLike = "/mine/myLike";
  static const redeemCode = "/mine/redeem_code"; //兑换码
  static const officialGroup = '/mine/official_group'; //官方群
  static const businessCooperation = '/mine/business_cooperation'; //官方群
  static const setting = '/mine/setting'; //设置
  static const visitors = '/mine/visitors'; //访客
  static const my_home = '/mine/my_home'; //主播主页

  ///主播
  static const anchorCenter = '/mine/anchor_center'; //主播中心
  static const anchorApply = '/mine/anchor_apply'; //申请成为主播
  static const anchorCallHistory = '/mine/anchor_call_history'; //通话记录
  static const anchorMessageGroup = '/mine/anchor_message_group'; //消息组
  static const anchorCreateFanGroup = '/mine/anchor_create_fan_group'; //创建粉丝团
  static const anchorStartLive = '/mine/anchor_start_live'; //开播
  static const anchorIncomeRecord = '/mine/anchor_income_record'; //收益记录
  static const anchorWithdraw = '/mine/anchor_withdraw'; //提现
  static const anchorGiftWall = '/mine/anchor_gift_wall'; //礼物墙
  static const anchorPopularity = '/mine/anchor_popularity'; //热门主播
  ///<<<<<<<<<<<<<<<<<<<<mine<<<<<<<<<<<<<<

  static const chatInfo = '/chat/info'; // 聊天资料
  static const chatRedEnvelopDetail = '/chat/redEnvelope/detail'; // 红包明细
  static const chatRedEnvelopRecord = '/chat/redEnvelope/record'; // 红包记录
  static const chatGroupMemberList = '/chat/group/member/list'; // 群成员列表
}
