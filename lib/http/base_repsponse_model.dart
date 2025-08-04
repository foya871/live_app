/*
 * @Author: wangdazhuang
 * @Date: 2024-07-19 09:07:00
 * @LastEditTime: 2024-10-19 14:25:00
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /live_app/lib/src/http/base_repsponse_model.dart
 */

import 'package:json2dart_safe/json2dart.dart';
import 'package:live_app/http/api_code.dart';

class BaseRespModel<T> {
  int? code;
  String? msg;
  T? data;

  BaseRespModel({this.code, this.data, this.msg});
  BaseRespModel.empty() : this.fromJson({});

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('code', this.code)
      ..put('msg', this.msg)
      ..put('data', this.data);
  }

  BaseRespModel.fromJson(Map<String, dynamic> json)
      : code = json.asInt('code'),
        msg = json.asString('msg'),
        data = json["data"] ?? {};

  static dynamic toBean(dynamic json) => BaseRespModel.fromJson(json);
  bool get success => code == ApiCode.ok;
}
