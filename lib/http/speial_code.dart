/*
 * @Author: wangdazhuang
 * @Date: 2024-10-16 14:05:57
 * @LastEditTime: 2024-10-16 14:08:12
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /live_app/lib/src/http/speial_code.dart
 */
typedef HttpSpecialCode = int;

abstract class HttpSpecialCodeEnum {
  ///刷新token
  // ignore: constant_identifier_names
  static const HttpSpecialCode RefreshToken = 301;

  ///重新登录
// ignore: constant_identifier_names
  static const HttpSpecialCode RefreshLogin = 302;

  ///token解析错误
// ignore: constant_identifier_names
  static const HttpSpecialCode TokenError = 1001;

  ///用户封禁
// ignore: constant_identifier_names
  static const HttpSpecialCode Forbidden = 1002;

  ///用户不存在
// ignore: constant_identifier_names
  static const HttpSpecialCode UserNotExsit = 1003;
}
