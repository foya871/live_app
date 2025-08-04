import 'package:json2dart_safe/json2dart.dart';
import 'package:live_app/model/play/cdn_model.dart';

class CommunityAudioModel {
  String? id;
  String? audioUrl;
  String? coverImg;
  int? playTime;
  String? title;
  CdnRsp? cdnRes;

  CommunityAudioModel({
    this.id,
    this.audioUrl,
    this.coverImg,
    this.playTime,
    this.title,
    this.cdnRes,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('id', id)
      ..put('audioUrl', audioUrl)
      ..put('coverImg', coverImg)
      ..put('playTime', playTime)
      ..put('title', title)
      ..put('cdnRes', cdnRes);
  }

  CommunityAudioModel.fromJson(Map<String, dynamic> json) {
    id = json.asString('id');
    audioUrl = json.asString('audioUrl');
    coverImg = json.asString('coverImg');
    playTime = json.asInt('playTime');
    title = json.asString('title');
    cdnRes = json.asBean(
        'cdnRes', (v) => CdnRsp.fromJson(Map<String, dynamic>.from(v)));
  }

  static CommunityAudioModel toBean(dynamic json) =>
      CommunityAudioModel.fromJson(json);
}
