import 'package:json2dart_safe/json2dart.dart';

class FeedbackReleaseModel {
  String? feedbackDesc; //反馈描述
  String? feedbackType; //反馈类型
  List<String>? images; //图片

  FeedbackReleaseModel({
    this.feedbackDesc,
    this.feedbackType,
    this.images,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('feedbackDesc', feedbackDesc)
      ..put('feedbackType', feedbackType)
      ..put('images', images);
  }

  FeedbackReleaseModel.fromJson(Map<String, dynamic> json) {
    feedbackDesc = json.asString('feedbackDesc');
    feedbackType = json.asString('feedbackType');
    images = json.asList<String>('images');
  }

  static FeedbackReleaseModel toBean(dynamic json) =>
      FeedbackReleaseModel.fromJson(json);
}
