import 'package:json2dart_safe/json2dart.dart';
import 'package:live_app/utils/utils.dart';

class RandoBloggerModel{
  int? userId;
  String? nickName;
  String? logo;
  String? age;
  String? job;
  int? onlineStats;
  bool? showFace;
  List<String>? interestType;
  int? userType;///用户类型 1: app用户 2：假用户 3：主播 4: 经纪人

  RandoBloggerModel({this.userId,this.nickName,this.logo,this.age,this.job,this.showFace,this.interestType,this.userType,this.onlineStats,});

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('userId',this.userId)
      ..put('nickName',this.nickName)
      ..put('logo',this.logo)
      ..put('age',this.age)
      ..put('job',this.job)
      ..put('showFace',this.showFace)
      ..put('interestType',this.interestType)
      ..put('userType',this.userType)
      ..put('onlineStats',this.onlineStats)
    ;
  }

  RandoBloggerModel.fromJson(Map<String, dynamic> json) {
    this.userId=json.asInt('userId');
    this.nickName=json.asString('nickName');
    this.logo=json.asString('logo');
    this.age=json.asString('age');
    this.job=json.asString('job');
    this.showFace=json.asBool('showFace');
    this.interestType=json.asList<String>('interestType',null);
    this.userType=json.asInt('userType');
    this.onlineStats=json.asInt('onlineStats');
  }

  static RandoBloggerModel toBean(Map<String, dynamic> json) => RandoBloggerModel.fromJson(json);
  
  String info(){
    if(isEmpty(age) && notEmpty(job)){
      return job!;
    }
    if(isEmpty(job) && notEmpty(age)){
      return "$age岁";
    }
    return "$age岁/$job";
  }
  
  
}