import 'package:json2dart_safe/json2dart.dart';

class DynamicSourceModel{
  String? title;
  int? dynamicId;
  int? videoId;
  List<String>? coverImg;
  int? userId;
  String? nickName;
  bool? attention;
  bool? like;
  int? fakeLikes;
  int? commentNum;
  int? classifyType;

  DynamicSourceModel({this.title,this.dynamicId,this.videoId,this.coverImg,this.userId,this.nickName,this.attention,this.like,this.fakeLikes,this.commentNum,this.classifyType,});

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('title',this.title)
      ..put('dynamicId',this.dynamicId)
      ..put('videoId',this.videoId)
      ..put('coverImg',this.coverImg)
      ..put('userId',this.userId)
      ..put('nickName',this.nickName)
      ..put('attention',this.attention)
      ..put('like',this.like)
      ..put('fakeLikes',this.fakeLikes)
      ..put('commentNum',this.commentNum)
      ..put('classifyType',this.classifyType);
  }

  DynamicSourceModel.fromJson(Map<String, dynamic> json) {
    this.title=json.asString('title');
    this.dynamicId=json.asInt('dynamicId');
    this.videoId=json.asInt('videoId');
    this.coverImg=json.asList<String>('coverImg',null);
    this.userId=json.asInt('userId');
    this.nickName=json.asString('nickName');
    this.attention=json.asBool('attention');
    this.like=json.asBool('like');
    this.fakeLikes=json.asInt('fakeLikes');
    this.commentNum=json.asInt('commentNum');
    this.classifyType=json.asInt('classifyType');
  }

  static DynamicSourceModel toBean(Map<String, dynamic> json) => DynamicSourceModel.fromJson(json);

  String classifyName(){
    switch(classifyType){
      case 1:
        return "动态";
      case 2:
        return "树洞";
      case 3:
        return "把妹三千";
      case 4:
        return "每日推荐";
      case 5:
        return "写真";
      case 6:
        return "漫画";
      case 7:
        return "游戏";
      case 8:
        return "小说";
      case 9:
        return "视频";
      default:
        return "";
    }
  }


}

