import 'package:json2dart_safe/json2dart.dart';
import 'package:live_app/model/community/community_audio_model.dart';
import 'package:live_app/model/community/community_video_model.dart';

class CommunityInfoModel {
  int? dataType; //动态类型:0-普通 1-图片 2-视频 3-音频
  int? type; //动态类型:0-普通 1-图片 2-视频 3-音频
  String? text;
  String? image;
  List<String>? images;
  CommunityVideoModel? video;
  CommunityAudioModel? audio;

  CommunityInfoModel.addText(int this.dataType, String this.text);

  CommunityInfoModel.addImage(int this.dataType, String this.image);

  CommunityInfoModel.addVideo(
      int this.dataType, CommunityVideoModel this.video);

  CommunityInfoModel.addAudio(
      int this.dataType, CommunityAudioModel this.audio);

  CommunityInfoModel({
    this.dataType,
    this.type,
    this.text,
    this.image,
    this.images,
    this.video,
    this.audio,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('dataType', dataType)
      ..put('type', type)
      ..put('text', text)
      ..put('image', image)
      ..put('images', images)
      ..put('video', video)
      ..put('audio', audio);
  }

  CommunityInfoModel.fromJson(Map<String, dynamic> json) {
    dataType = json.asInt('dataType');
    type = json.asInt('type');
    text = json.asString('text');
    image = json.asString('image');
    images = json.asList<String>('images');
    video = json.asBean('video',
        (v) => CommunityVideoModel.fromJson(Map<String, dynamic>.from(v)));
    audio = json.asBean('audio',
        (v) => CommunityAudioModel.fromJson(Map<String, dynamic>.from(v)));
  }

  static CommunityInfoModel toBean(dynamic json) =>
      CommunityInfoModel.fromJson(json);
}
