import 'package:live_app/model/community/community_audio_model.dart';
import 'package:live_app/model/community/community_video_model.dart';
import 'package:json2dart_safe/json2dart.dart';

class CommunityReleaseModel {
  int? dynamicType; //动态类型:1-图文 2-视频
  int? classifyType; //类型 1-动态，2-树洞
  String? title; //动态标题
  String? contentText; //动态文本内容
  double? price; //价格
  bool? featuredOrFans; //是否粉丝专属
  List<String>? images; //图片
  List<String>? coverImg; //封面
  List<String>? topics; //话题
  List<String>? topicNames; //话题
  CommunityVideoModel? video; //视频
  CommunityAudioModel? audio; //音频

  CommunityReleaseModel({
    this.dynamicType,
    this.classifyType,
    this.title,
    this.contentText,
    this.price,
    this.featuredOrFans,
    this.images,
    this.coverImg,
    this.topics,
    this.topicNames,
    this.video,
    this.audio,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('dynamicType', dynamicType)
      ..put('classifyType', classifyType)
      ..put('title', title)
      ..put('contentText', contentText)
      ..put('price', price)
      ..put('featuredOrFans', featuredOrFans)
      ..put('images', images)
      ..put('coverImg', coverImg)
      ..put('topics', topics)
      ..put('topicNames', topicNames)
      ..put('video', video?.toJson())
      ..put('audio', audio?.toJson());
  }

  CommunityReleaseModel.fromJson(Map<String, dynamic> json) {
    dynamicType = json.asInt('dynamicType');
    classifyType = json.asInt('classifyType');
    title = json.asString('title');
    contentText = json.asString('contentText');
    price = json.asDouble('price');
    featuredOrFans = json.asBool('featuredOrFans');
    images = json.asList<String>('images');
    coverImg = json.asList<String>('coverImg');
    topics = json.asList<String>('topics');
    topicNames = json.asList<String>('topicNames');
    video = json.asBean('video',
        (v) => CommunityVideoModel.fromJson(Map<String, dynamic>.from(v)));
    audio = json.asBean('audio',
            (v) => CommunityAudioModel.fromJson(Map<String, dynamic>.from(v)));
  }

  static CommunityReleaseModel toBean(dynamic json) =>
      CommunityReleaseModel.fromJson(json);
}
