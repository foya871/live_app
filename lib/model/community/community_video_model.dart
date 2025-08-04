import 'package:json2dart_safe/json2dart.dart';
import 'package:live_app/model/play/cdn_model.dart';

class CommunityVideoModel {
  String? id;
  String? videoUrl;
  String? authKey;
  String? coverImg;
  int? height;
  int? width;
  int? playTime;
  String? resourceTitle;
  String? title;
  CdnRsp? cdnRes;

  CommunityVideoModel({
    this.id,
    this.videoUrl,
    this.authKey,
    this.coverImg,
    this.height,
    this.width,
    this.playTime,
    this.resourceTitle,
    this.title,
    this.cdnRes,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('id', id)
      ..put('videoUrl', videoUrl)
      ..put('authKey', authKey)
      ..put('coverImg', coverImg)
      ..put('height', height)
      ..put('width', width)
      ..put('playTime', playTime)
      ..put('resourceTitle', resourceTitle)
      ..put('title', title)
      ..put('cdnRes', cdnRes);
  }

  CommunityVideoModel.fromJson(Map<String, dynamic> json) {
    id = json.asString('id');
    videoUrl = json.asString('videoUrl');
    authKey = json.asString('authKey');
    coverImg = json.asString('coverImg');
    height = json.asInt('height');
    width = json.asInt('width');
    playTime = json.asInt('playTime');
    resourceTitle = json.asString('resourceTitle');
    title = json.asString('title');
    cdnRes = json.asBean(
        'cdnRes', (v) => CdnRsp.fromJson(Map<String, dynamic>.from(v)));
  }

  static CommunityVideoModel toBean(dynamic json) =>
      CommunityVideoModel.fromJson(json);
}
