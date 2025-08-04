import 'package:json2dart_safe/json2dart.dart';

class CommunitySourceModel {
  int? sourceId; //来源id
  String? sourceTitle; //来源标题
  int? type; //类型

  CommunitySourceModel({
    this.sourceId,
    this.sourceTitle,
    this.type,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('sourceId', sourceId)
      ..put('sourceTitle', sourceTitle)
      ..put('type', type);
  }

  CommunitySourceModel.fromJson(Map<String, dynamic> json) {
    sourceId = json.asInt('sourceId');
    sourceTitle = json.asString('sourceTitle');
    type = json.asInt('type');
  }

  static CommunitySourceModel toBean(dynamic json) => CommunitySourceModel.fromJson(json);
}