/*
 * @Author: wangdazhuang
 * @Date: 2024-10-19 09:15:31
 * @LastEditTime: 2025-03-07 16:50:54
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /live_app/lib/http/http_special_code_handler.dart
 */
import 'package:dio/dio.dart' as ddd;
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:live_app/components/restart_app/restart_app_dialog.dart';
import '../components/easy_toast.dart';
import '../utils/logger.dart';

//// 处理特殊业务码
abstract class HttpSpecialCodeHandler {
  static void doAction(ddd.Response<dynamic> response) {
    var code = 200;
    final resData = response.data;
    if (resData is Map) {
      code = resData["code"];
    }
    logger.d("special code >>>>> $code");
    EasyToast.show(response.realUri.toString());
    //其他的情况都重新登陆 301 302 1001 1002 1003
    if (SmartDialog.checkExist()) return;
    RestartAppDialog.show(msg: response.realUri.toString());
  }
}
