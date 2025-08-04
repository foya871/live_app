import 'package:json2dart_safe/json2dart.dart';

class DailyRecommendModel{
  String? monthStr;
  List<DynamicList>? dynamicList;

  DailyRecommendModel({this.monthStr,this.dynamicList,});

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('monthStr',this.monthStr)
      ..put('dynamicList', this.dynamicList?.map((v)=>v.toJson()).toList());
  }

  DailyRecommendModel.fromJson(Map<String, dynamic> json) {
    this.monthStr=json.asString('monthStr');
    this.dynamicList=json.asList<DynamicList>('dynamicList',(v)=>DynamicList.fromJson(v as Map<String, dynamic>));
  }

  static DailyRecommendModel toBean(Map<String, dynamic> json) => DailyRecommendModel.fromJson(json);
}

class DynamicList{
  int? dynamicId;
  List<String>? coverImg;
  String? checkAt;

  DynamicList({this.dynamicId,this.coverImg,this.checkAt,});

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('dynamicId',this.dynamicId)
      ..put('coverImg',this.coverImg)
      ..put('checkAt',this.checkAt);
  }

  DynamicList.fromJson(Map<String, dynamic> json) {
    this.dynamicId=json.asInt('dynamicId');
    this.coverImg=json.asList<String>('coverImg',null);
    this.checkAt=json.asString('checkAt');
  }
}