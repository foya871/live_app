import 'package:json2dart_safe/json2dart.dart';

class DynamicModel {
  int? dynamicId;
  int? dynamicType; //动态类型:1-图文 2-视频 3-音频
  int? dynamicMark; //0-免费，1-vip，2-付费
  String? topics;
  String? title;
  String? subtitle;
  double? price;
  List<String>? coverImg;
  List<Contents>? contents;
  int? userId;
  String? nickName;
  String? logo;
  int? vipType; //用户会员类型 (0-普通用户; 1-体验卡; 2-周卡; 4-月卡; 6-季卡; 9-年卡)
  bool? topDynamic; //是否置顶：true-置顶 false-不置顶
  bool? isRecommend;
  int? status; //状态：1-未审核 2-已通过 3-已拒绝
  String? checkAt;
  bool? attention;
  bool? like;
  int? fakeLikes;
  int? fakeWatchTimes;
  int? commentNum;
  int?
      classifyType; //类型 1-动态，2-树洞，3-把妹三千，4-每日推荐，5-写真 6-漫画 7-游戏 8-小说 9-视频 (1-动态; 2-树洞; 3-把妹三千; 4-每日推荐; 5-写真; 6-漫画; 7-游戏; 8-小说; 9-视频)
  int? realIncomeCount;
  int? imgNum;
  List<String>? userTags;
  List<SourceList>? sourceList;
  String? gameDownUrl;
  int? periodsNum;
  int? viewersNum;
  List<String>? viewersLogo;
  bool? canWatch;
  int? reasonType; //不能看原因：1-vip 2-付费

//// (1-动态; 2-树洞; 3-把妹三千; 4-每日推荐; 5-写真; 6-漫画; 7-游戏; 8-小说; 9-视频)
  bool get isDynamic => classifyType == 1;
  bool get isTreeHole => classifyType == 2;
  bool get isBaMeiSanQian => classifyType == 3;
  bool get isMeiRitj => classifyType == 4;
  bool get isPortray => classifyType == 5;
  bool get isComic => classifyType == 6;
  bool get isGame => classifyType == 7;
  bool get isNovel => classifyType == 8;
  bool get isVideo => classifyType == 9;

  DynamicModel({
    this.dynamicId,
    this.dynamicType,
    this.dynamicMark,
    this.topics,
    this.title,
    this.subtitle,
    this.price,
    this.coverImg,
    this.contents,
    this.userId,
    this.nickName,
    this.logo,
    this.vipType,
    this.topDynamic,
    this.isRecommend,
    this.status,
    this.checkAt,
    this.attention,
    this.like,
    this.fakeLikes,
    this.fakeWatchTimes,
    this.commentNum,
    this.classifyType,
    this.realIncomeCount,
    this.imgNum,
    this.userTags,
    this.sourceList,
    this.gameDownUrl,
    this.periodsNum,
    this.viewersNum,
    this.viewersLogo,
    this.canWatch,
    this.reasonType,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('dynamicId', this.dynamicId)
      ..put('dynamicType', this.dynamicType)
      ..put('dynamicMark', this.dynamicMark)
      ..put('topics', this.topics)
      ..put('title', this.title)
      ..put('subtitle', this.subtitle)
      ..put('price', this.price)
      ..put('coverImg', this.coverImg)
      ..put('contents', this.contents?.map((v) => v.toJson()).toList())
      ..put('userId', this.userId)
      ..put('nickName', this.nickName)
      ..put('logo', this.logo)
      ..put('vipType', this.vipType)
      ..put('topDynamic', this.topDynamic)
      ..put('isRecommend', this.isRecommend)
      ..put('status', this.status)
      ..put('checkAt', this.checkAt)
      ..put('attention', this.attention)
      ..put('like', this.like)
      ..put('fakeLikes', this.fakeLikes)
      ..put('fakeWatchTimes', this.fakeWatchTimes)
      ..put('commentNum', this.commentNum)
      ..put('classifyType', this.classifyType)
      ..put('realIncomeCount', this.realIncomeCount)
      ..put('imgNum', this.imgNum)
      ..put('userTags', this.userTags)
      ..put('sourceList', this.sourceList?.map((v) => v.toJson()).toList())
      ..put('gameDownUrl', this.gameDownUrl)
      ..put('periodsNum', this.periodsNum)
      ..put('viewersNum', this.viewersNum)
      ..put('viewersLogo', this.viewersLogo)
      ..put('canWatch', this.canWatch)
      ..put('reasonType', this.reasonType);
  }

  DynamicModel.fromJson(Map<String, dynamic> json) {
    this.dynamicId = json.asInt('dynamicId');
    this.dynamicType = json.asInt('dynamicType');
    this.dynamicMark = json.asInt('dynamicMark');
    this.topics = json.asString('topics');
    this.title = json.asString('title');
    this.subtitle = json.asString('subtitle');
    this.price = json.asDouble('price');
    this.coverImg = json.asList<String>('coverImg', null);
    this.contents = json.asList<Contents>(
        'contents', (v) => Contents.fromJson(v as Map<String, dynamic>));
    this.userId = json.asInt('userId');
    this.nickName = json.asString('nickName');
    this.logo = json.asString('logo');
    this.vipType = json.asInt('vipType');
    this.topDynamic = json.asBool('topDynamic');
    this.isRecommend = json.asBool('isRecommend');
    this.status = json.asInt('status');
    this.checkAt = json.asString('checkAt');
    this.attention = json.asBool('attention');
    this.like = json.asBool('like');
    this.fakeLikes = json.asInt('fakeLikes');
    this.fakeWatchTimes = json.asInt('fakeWatchTimes');
    this.commentNum = json.asInt('commentNum');
    this.classifyType = json.asInt('classifyType');
    this.realIncomeCount = json.asInt('realIncomeCount');
    this.imgNum = json.asInt('imgNum');
    this.userTags = json.asList<String>('userTags', null);
    this.sourceList = json.asList<SourceList>(
        'sourceList', (v) => SourceList.fromJson(v as Map<String, dynamic>));
    this.gameDownUrl = json.asString('gameDownUrl');
    this.periodsNum = json.asInt('periodsNum');
    this.viewersNum = json.asInt('viewersNum');
    this.viewersLogo = json.asList<String>('viewersLogo', null);
    this.canWatch = json.asBool('canWatch');
    this.reasonType = json.asInt('reasonType');
  }

  static DynamicModel toBean(Map<String, dynamic> json) =>
      DynamicModel.fromJson(json);
}

class Contents {
  int? type; //动态类型:0-普通 1-图片 2-视频 3-音频 4-文本加粗
  String? text;
  List<String>? images;
  Video? video;
  Audio? audio;

  bool get isCommon => type == 0;
  bool get isPic => type == 1;
  bool get isVideo => type == 2;
  bool get isAudio => type == 3;
  bool get isTxt => type == 0;

  Contents({
    this.type,
    this.text,
    this.images,
    this.video,
    this.audio,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('type', this.type)
      ..put('text', this.text)
      ..put('images', this.images)
      ..put('video', this.video?.toJson())
      ..put('audio', this.audio?.toJson());
  }

  Contents.fromJson(Map<String, dynamic> json) {
    this.type = json.asInt('type');
    this.text = json.asString('text');
    this.images = json.asList<String>('images', null);
    this.video =
        json.asBean('video', (v) => Video.fromJson(v as Map<String, dynamic>));
    this.audio =
        json.asBean('audio', (v) => Audio.fromJson(v as Map<String, dynamic>));
  }
}

class SourceList {
  int? sourceId;
  String? sourceTitle;
  int? type;

  SourceList({
    this.sourceId,
    this.sourceTitle,
    this.type,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('sourceId', this.sourceId)
      ..put('sourceTitle', this.sourceTitle)
      ..put('type', this.type);
  }

  SourceList.fromJson(Map<String, dynamic> json) {
    this.sourceId = json.asInt('sourceId');
    this.sourceTitle = json.asString('sourceTitle');
    this.type = json.asInt('type');
  }
}

class Video {
  int? id;
  String? title;
  String? resourceTitle;
  String? videoUrl;
  String? coverImg;
  int? playTime;
  int? height;
  int? width;
  String? authKey;
  CdnRes? cdnRes;

  Video({
    this.id,
    this.title,
    this.resourceTitle,
    this.videoUrl,
    this.coverImg,
    this.playTime,
    this.height,
    this.width,
    this.authKey,
    this.cdnRes,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('id', this.id)
      ..put('title', this.title)
      ..put('resourceTitle', this.resourceTitle)
      ..put('videoUrl', this.videoUrl)
      ..put('coverImg', this.coverImg)
      ..put('playTime', this.playTime)
      ..put('height', this.height)
      ..put('width', this.width)
      ..put('authKey', this.authKey)
      ..put('cdnRes', this.cdnRes?.toJson());
  }

  Video.fromJson(Map<String, dynamic> json) {
    this.id = json.asInt('id');
    this.title = json.asString('title');
    this.resourceTitle = json.asString('resourceTitle');
    this.videoUrl = json.asString('videoUrl');
    this.coverImg = json.asString('coverImg');
    this.playTime = json.asInt('playTime');
    this.height = json.asInt('height');
    this.width = json.asInt('width');
    this.authKey = json.asString('authKey');
    this.cdnRes = json.asBean(
        'cdnRes', (v) => CdnRes.fromJson(v as Map<String, dynamic>));
  }

  static Video toBean(Map<String, dynamic> json) => Video.fromJson(json);
}

class CdnRes {
  String? id;
  String? line;
  String? mark;
  String? vip;

  CdnRes({
    this.id,
    this.line,
    this.mark,
    this.vip,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('id', this.id)
      ..put('line', this.line)
      ..put('mark', this.mark)
      ..put('vip', this.vip);
  }

  CdnRes.fromJson(Map<String, dynamic> json) {
    this.id = json.asString('id');
    this.line = json.asString('line');
    this.mark = json.asString('mark');
    this.vip = json.asString('vip');
  }
}

class Audio {
  String? id;
  String? audioUrl;
  String? title;
  String? coverImg;
  int? playTime;
  CdnRes? cdnRes;

  Audio({
    this.id,
    this.audioUrl,
    this.title,
    this.coverImg,
    this.playTime,
    this.cdnRes,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('id', this.id)
      ..put('audioUrl', this.audioUrl)
      ..put('title', this.title)
      ..put('coverImg', this.coverImg)
      ..put('playTime', this.playTime)
      ..put('cdnRes', this.cdnRes?.toJson());
  }

  Audio.fromJson(Map<String, dynamic> json) {
    this.id = json.asString('id');
    this.audioUrl = json.asString('audioUrl');
    this.title = json.asString('title');
    this.coverImg = json.asString('coverImg');
    this.playTime = json.asInt('playTime');
    this.cdnRes = json.asBean(
        'cdnRes', (v) => CdnRes.fromJson(v as Map<String, dynamic>));
  }

  static Audio toBean(Map<String, dynamic> json) => Audio.fromJson(json);
}
