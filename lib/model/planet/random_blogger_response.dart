
import 'package:json2dart_safe/json2dart.dart';
import 'package:live_app/model/planet/random_blogger_model.dart';

class RandomBloggerResponse{
  
  int? total;
  List<RandoBloggerModel>? data;
  String? domain;

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('total',this.total)
      ..put('data',this.data?.map((v)=>v.toJson()).toList())
      ..put('domain',this.domain);
  }

  RandomBloggerResponse.fromJson(Map<String, dynamic> json) {
    this.total=json.asInt('total');
    this.data=json.asList<RandoBloggerModel>("data",(v)=> RandoBloggerModel.fromJson(v as Map<String, dynamic>));
    this.domain=json.asString('domain');
  }
  
  
}

