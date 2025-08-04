import 'package:json2dart_safe/json2dart.dart';
import 'package:live_app/model/mine/spread_user_model.dart';

class InviteRecordModel{
  List<SpreadUserModel>? allList;
  List<SpreadUserModel>? todayList;

  InviteRecordModel({this.allList,this.todayList,});

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('allList', this.allList?.map((v)=>v.toJson()).toList())
      ..put('todayList', this.todayList?.map((v)=>v.toJson()).toList());
  }

  InviteRecordModel.fromJson(Map<String, dynamic> json) {
    this.allList=json.asList<SpreadUserModel>('allList',(v)=>SpreadUserModel.fromJson(v as Map<String,dynamic>));
    this.todayList=json.asList<SpreadUserModel>('todayList',(v)=>SpreadUserModel.fromJson(v as Map<String,dynamic>));
  }

  static InviteRecordModel toBean(Map<String, dynamic> json) => InviteRecordModel.fromJson(json);
}

