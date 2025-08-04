import 'package:json2dart_safe/json2dart.dart';
import 'package:live_app/model/mall_goods/goods_model.dart';

class GoodsRecordModel {
  String? address;
  String? createdAt;
  String? desc;
  String? id;
  String? orderSn;
  GoodsModel? productInfo;
  int? status;
  String? updatedAt;
  int? userId;

  GoodsRecordModel({
    this.address,
    this.createdAt,
    this.desc,
    this.id,
    this.orderSn,
    this.productInfo,
    this.status,
    this.updatedAt,
    this.userId,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('address', this.address)
      ..put('createdAt', this.createdAt)
      ..put('desc', this.desc)
      ..put('id', this.id)
      ..put('orderSn', this.orderSn)
      ..put('productInfo', this.productInfo?.toJson())
      ..put('status', this.status)
      ..put('updatedAt', this.updatedAt)
      ..put('userId', this.userId);
  }

  GoodsRecordModel.fromJson(Map<String, dynamic> json) {
    this.address = json.asString('address');
    this.createdAt = json.asString('createdAt');
    this.desc = json.asString('desc');
    this.id = json.asString('id');
    this.orderSn = json.asString('orderSn');
    productInfo = json.asBean('productInfo',
        (v) => GoodsModel.fromJson(Map<String, dynamic>.from(v)));
    this.status = json.asInt('status');
    this.updatedAt = json.asString('updatedAt');
    this.userId = json.asInt('userId');
  }

  static GoodsRecordModel toBean(Map<String, dynamic> json) =>
      GoodsRecordModel.fromJson(json);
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
