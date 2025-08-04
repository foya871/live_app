import 'package:json2dart_safe/json2dart.dart';

class EmojiModel {
  String? id;
  String? title;
  List<String>? imgUrls;
  List<String>? previewUrl;
  int? hotNum;
  int? fakeHotNum;
  String? createdAt;
  String? updatedAt;
  int? price;
  String? downloadUrl;
  bool? canWatch;
  int? reasonType;

  EmojiModel({
    this.id,
    this.title,
    this.imgUrls,
    this.previewUrl,
    this.hotNum,
    this.fakeHotNum,
    this.createdAt,
    this.updatedAt,
    this.price,
    this.downloadUrl,
    this.canWatch,
    this.reasonType,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('id', this.id)
      ..put('title', this.title)
      ..put('imgUrls', this.imgUrls)
      ..put('previewUrl', this.previewUrl)
      ..put('hotNum', this.hotNum)
      ..put('fakeHotNum', this.fakeHotNum)
      ..put('createdAt', this.createdAt)
      ..put('updatedAt', this.updatedAt)
      ..put('price', price)
      ..put('downloadUrl', downloadUrl)
      ..put('canWatch', canWatch)
      ..put('reasonType', reasonType);
  }

  EmojiModel.fromJson(Map<String, dynamic> json) {
    this.id = json.asString('id');
    this.title = json.asString('title');
    this.imgUrls = json.asList<String>('imgUrls', null);
    this.previewUrl = json.asList<String>('previewUrl', null);
    this.hotNum = json.asInt('hotNum');
    this.fakeHotNum = json.asInt('fakeHotNum');
    this.createdAt = json.asString('createdAt');
    this.updatedAt = json.asString('updatedAt');
    price = json.asInt('price');
    downloadUrl = json.asString('downloadUrl');
    canWatch = json.asBool('canWatch');
    reasonType = json.asInt('reasonType');
  }

  static EmojiModel toBean(Map<String, dynamic> json) =>
      EmojiModel.fromJson(json);
}
