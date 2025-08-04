import 'package:json2dart_safe/json2dart.dart';

class GoodsModel {
  List<String>? banner;
  List<String>? classify;
  String? coverImg;
  String? createdAt;
  int? disGold;
  int? gold;
  String? id;
  List<Info>? info;
  int? inventoryNum;
  bool? isLimitTime;
  String? name;
  String? notice;
  String? productNum;
  int? soldNum;
  List<String>? tags;
  String? updatedAt;

  GoodsModel({
    this.banner,
    this.classify,
    this.coverImg,
    this.createdAt,
    this.disGold,
    this.gold,
    this.id,
    this.info,
    this.inventoryNum,
    this.isLimitTime,
    this.name,
    this.notice,
    this.productNum,
    this.soldNum,
    this.tags,
    this.updatedAt,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('banner', this.banner)
      ..put('classify', this.classify)
      ..put('coverImg', this.coverImg)
      ..put('createdAt', this.createdAt)
      ..put('disGold', this.disGold)
      ..put('gold', this.gold)
      ..put('id', this.id)
      ..put('info', this.info?.map((v) => v.toJson()).toList())
      ..put('inventoryNum', this.inventoryNum)
      ..put('isLimitTime', this.isLimitTime)
      ..put('name', this.name)
      ..put('notice', this.notice)
      ..put('productNum', this.productNum)
      ..put('soldNum', this.soldNum)
      ..put('tags', this.tags)
      ..put('updatedAt', this.updatedAt);
  }

  GoodsModel.fromJson(Map<String, dynamic> json) {
    this.banner = json.asList<String>('banner', null);
    this.classify = json.asList<String>('classify', null);
    this.coverImg = json.asString('coverImg');
    this.createdAt = json.asString('createdAt');
    this.disGold = json.asInt('disGold');
    this.gold = json.asInt('gold');
    this.id = json.asString('id');
    this.info = json.asList<Info>(
        'info', (v) => Info.fromJson(Map<String, dynamic>.from(v)));
    this.inventoryNum = json.asInt('inventoryNum');
    this.isLimitTime = json.asBool('isLimitTime');
    this.name = json.asString('name');
    this.notice = json.asString('notice');
    this.productNum = json.asString('productNum');
    this.soldNum = json.asInt('soldNum');
    this.tags = json.asList<String>('tags', null);
    this.updatedAt = json.asString('updatedAt');
  }

  static GoodsModel toBean(Map<String, dynamic> json) =>
      GoodsModel.fromJson(json);
}

class Info {
  List<String>? images;
  String? text;
  int? type;

  Info({
    this.images,
    this.text,
    this.type,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('images', this.images)
      ..put('text', this.text)
      ..put('type', this.type);
  }

  Info.fromJson(Map<String, dynamic> json) {
    this.images = json.asList<String>('images', null);
    this.text = json.asString('text');
    this.type = json.asInt('type');
  }
}
