/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-28 17:15:15
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-08-28 17:15:39
 * @FilePath: /live_app/lib/src/model/advertisements/app_update.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:json2dart_safe/json2dart.dart';

class AppUpdateModel {
  bool? hasNewVersion;
  String? info;
  bool? isForceUpdate;
  String? link;
  int? packageType;
  String? size;
  String? versionNum;

  AppUpdateModel({
    hasNewVersion,
    info,
    isForceUpdate,
    link,
    packageType,
    size,
    versionNum,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('hasNewVersion', hasNewVersion)
      ..put('info', info)
      ..put('isForceUpdate', isForceUpdate)
      ..put('link', link)
      ..put('packageType', packageType)
      ..put('size', size)
      ..put('versionNum', versionNum);
  }

  AppUpdateModel.fromJson(Map<String, dynamic> json) {
    hasNewVersion = json.asBool('hasNewVersion');
    info = json.asString('info');
    isForceUpdate = json.asBool('isForceUpdate');
    link = json.asString('link');
    packageType = json.asInt('packageType');
    size = json.asString('size');
    versionNum = json.asString('versionNum');
  }

  static AppUpdateModel toBean(Map<String, dynamic> json) =>
      AppUpdateModel.fromJson(json);
}
