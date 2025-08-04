import 'package:json2dart_safe/json2dart.dart';
import 'package:live_app/model/community/community_info_model.dart';
import 'package:live_app/model/community/community_source_model.dart';
import 'package:live_app/model/community/community_video_model.dart';
import 'package:live_app/model/community/creator_model.dart';
import 'package:live_app/model/community/topic_model.dart';

class CommunityModel {
  String? title; //动态标题
  String? checkAt; //审核时间
  String? cityName; //城市名
  int? commentNum; //评论数
  String? content; //动态内容
  List<TopicModel>? coteries; //话题
  List<CommunityInfoModel>? contents;
  List<CommunitySourceModel>? sourceList;
  String? createdAt; //创建时间
  int? dynamicId; //动态id
  int? dynamicType; //动态类型:1-图文 2-视频 3-音频 4-广告
  int? dynamicImgType; //动态图片类型：1-短图，2-长图
  int? dynamicMark; //1-vip，2-付费
  int? classifyType; //类型 1-动态，2-树洞，3-把妹三千，4-每日推荐，5-写真 6-漫画 7-游戏 8-小说 9-视频 (1-动态; 2-树洞; 3-把妹三千; 4-每日推荐; 5-写真; 6-漫画; 7-游戏; 8-小说; 9-视频)
  List<String>? dynamicImg; //动态图片
  List<String>? images; //动态图片
  List<String>? coverImg; //封面
  List<String>? topics; //话题
  List<String>? userTags; //标签
  CommunityVideoModel? video; //视频
  CreatorModel? creator;
  int? videoId;
  int? watchNum; //浏览人数
  int? fakeWatchTimes; //伪造被观看次数
  int? likes; //点赞次数
  int? fakeLikes; //伪造点赞次数
  int? realLikes; //真实点赞次数
  int? favorites;
  int? imgNum;
  int? audioPlayTime;
  int? realIncomeCount;//购买次数
  bool? isLike; //是否点赞
  bool? isFavorite; //是否收藏
  bool? isAttention; // 是否关注
  bool? attention; // 是否关注
  bool? isUnlock; // 是否解锁
  bool? isUpUser; // 是否UP主
  bool? topDynamic; // 是否置顶
  bool? officialTopDynamic;
  bool? canWatch;
  bool? isRecommend;//是否官方认证
  bool? like;//是否点赞
  double? gold; //价格
  double? price;
  double? imgHeight; //图片高度
  double? imgWidth; // 图片宽度
  int? status; //状态：1-未审核 2-已通过 3-已拒绝
  String? notPass; //审核不通过原因
  int? jumpType; //跳转类型 1、内部跳转 2、外部跳转
  String? jumpUrl; //跳转地址
  int? topSortNum; //置顶排序（大于0显示置顶标识）
  int? userId; //用户ID
  String? nickName; //用户昵称
  String? logo; //头像
  String? topic; //话题
  String? contentText;
  String? notes;
  String? audioUrl;
  String? subtitle;//副标题
  int? gender; //用户性别 1-女,2-男,3-保密
  int? vipType; //用户会员类型 (0-普通用户-0; 1-体验卡-0; 2-周卡-1; 4-月卡-2; 6-季卡-3; 9-年卡-4)

  CommunityModel({
    this.title,
    this.checkAt,
    this.cityName,
    this.commentNum,
    this.content,
    this.coteries,
    this.contents,
    this.sourceList,
    this.createdAt,
    this.dynamicId,
    this.dynamicType,
    this.dynamicImgType,
    this.dynamicMark,
    this.classifyType,
    this.dynamicImg,
    this.images,
    this.coverImg,
    this.topics,
    this.userTags,
    this.video,
    this.creator,
    this.videoId,
    this.watchNum,
    this.fakeWatchTimes,
    this.likes,
    this.fakeLikes,
    this.realLikes,
    this.favorites,
    this.imgNum,
    this.audioPlayTime,
    this.realIncomeCount,
    this.isLike,
    this.isFavorite,
    this.isAttention,
    this.attention,
    this.isUnlock,
    this.isUpUser,
    this.topDynamic,
    this.officialTopDynamic,
    this.canWatch,
    this.isRecommend,
    this.like,
    this.gold,
    this.price,
    this.imgHeight,
    this.imgWidth,
    this.status,
    this.notPass,
    this.jumpType,
    this.jumpUrl,
    this.topSortNum,
    this.userId,
    this.nickName,
    this.logo,
    this.topic,
    this.contentText,
    this.notes,
    this.audioUrl,
    this.subtitle,
    this.gender,
    this.vipType,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('title', title)
      ..put('checkAt', checkAt)
      ..put('cityName', cityName)
      ..put('commentNum', commentNum)
      ..put('content', content)
      ..put('coteries', coteries)
      ..put('contents', contents)
      ..put('sourceList', sourceList)
      ..put('createdAt', createdAt)
      ..put('dynamicId', dynamicId)
      ..put('dynamicType', dynamicType)
      ..put('dynamicImgType', dynamicImgType)
      ..put('dynamicMark', dynamicMark)
      ..put('classifyType', classifyType)
      ..put('dynamicImg', dynamicImg)
      ..put('images', images)
      ..put('coverImg', coverImg)
      ..put('topics', topics)
      ..put('userTags', userTags)
      ..put('video', video)
      ..put('creator', creator)
      ..put('videoId', videoId)
      ..put('watchNum', watchNum)
      ..put('fakeWatchTimes', fakeWatchTimes)
      ..put('likes', likes)
      ..put('fakeLikes', fakeLikes)
      ..put('realLikes', realLikes)
      ..put('favorites', favorites)
      ..put('imgNum', imgNum)
      ..put('audioPlayTime', audioPlayTime)
      ..put('realIncomeCount', realIncomeCount)
      ..put('isLike', isLike)
      ..put('isFavorite', isFavorite)
      ..put('isAttention', isAttention)
      ..put('attention', attention)
      ..put('isUnlock', isUnlock)
      ..put('isUpUser', isUpUser)
      ..put('topDynamic', topDynamic)
      ..put('officialTopDynamic', officialTopDynamic)
      ..put('canWatch', canWatch)
      ..put('isRecommend', isRecommend)
      ..put('like', like)
      ..put('gold', gold)
      ..put('price', price)
      ..put('imgHeight', imgHeight)
      ..put('imgWidth', imgWidth)
      ..put('status', status)
      ..put('notPass', notPass)
      ..put('jumpType', jumpType)
      ..put('jumpUrl', jumpUrl)
      ..put('topSortNum', topSortNum)
      ..put('userId', userId)
      ..put('nickName', nickName)
      ..put('logo', logo)
      ..put('topic', topic)
      ..put('contentText', contentText)
      ..put('notes', notes)
      ..put('audioUrl', audioUrl)
      ..put('subtitle', subtitle)
      ..put('gender', gender)
      ..put('vipType', vipType);
  }

  CommunityModel.fromJson(Map<String, dynamic> json) {
    title = json.asString('title');
    checkAt = json.asString('checkAt');
    cityName = json.asString('cityName');
    commentNum = json.asInt('commentNum');
    content = json.asString('content');
    coteries = json.asList<TopicModel>('coteries', TopicModel.toBean);
    contents = json.asList<CommunityInfoModel>('contents', CommunityInfoModel.toBean);
    sourceList = json.asList<CommunitySourceModel>('sourceList', CommunitySourceModel.toBean);
    createdAt = json.asString('createdAt');
    dynamicId = json.asInt('dynamicId');
    dynamicType = json.asInt('dynamicType');
    dynamicImgType = json.asInt('dynamicImgType');
    dynamicMark = json.asInt('dynamicMark');
    classifyType = json.asInt('classifyType');
    dynamicImg = json.asList<String>('dynamicImg');
    images = json.asList<String>('images');
    coverImg = json.asList<String>('coverImg');
    topics = json.asList<String>('topics');
    userTags = json.asList<String>('userTags');
    video = json.asBean('video',
        (v) => CommunityVideoModel.fromJson(Map<String, dynamic>.from(v)));
    creator = json.asBean(
        'creator', (v) => CreatorModel.fromJson(Map<String, dynamic>.from(v)));
    videoId = json.asInt('videoId');
    watchNum = json.asInt('watchNum');
    fakeWatchTimes = json.asInt('fakeWatchTimes');
    likes = json.asInt('likes');
    fakeLikes = json.asInt('fakeLikes');
    realLikes = json.asInt('realLikes');
    favorites = json.asInt('favorites');
    imgNum = json.asInt('imgNum');
    audioPlayTime = json.asInt('audioPlayTime');
    realIncomeCount = json.asInt('realIncomeCount');
    isLike = json.asBool('isLike');
    isFavorite = json.asBool('isFavorite');
    isAttention = json.asBool('isAttention');
    attention = json.asBool('attention');
    isUnlock = json.asBool('isUnlock');
    isUpUser = json.asBool('isUpUser');
    topDynamic = json.asBool('topDynamic');
    officialTopDynamic = json.asBool('officialTopDynamic');
    canWatch = json.asBool('canWatch');
    isRecommend = json.asBool('isRecommend');
    like = json.asBool('like');
    gold = json.asDouble('gold');
    price = json.asDouble('price');
    imgHeight = json.asDouble('imgHeight');
    imgWidth = json.asDouble('imgWidth');
    status = json.asInt('status');
    notPass = json.asString('notPass');
    jumpType = json.asInt('jumpType');
    jumpUrl = json.asString('jumpUrl');
    topSortNum = json.asInt('topSortNum');
    userId = json.asInt('userId');
    nickName = json.asString('nickName');
    logo = json.asString('logo');
    topic = json.asString('topic');
    contentText = json.asString('contentText');
    notes = json.asString('notes');
    audioUrl = json.asString('audioUrl');
    subtitle = json.asString('subtitle');
    gender = json.asInt('gender');
    vipType = json.asInt('vipType');
  }

  static CommunityModel toBean(dynamic json) => CommunityModel.fromJson(json);
}
