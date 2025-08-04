/*
 * @Author: wangdazhuang
 * @Date: 2024-07-19 09:47:51
 * @LastEditTime: 2024-10-29 19:47:07
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /live_app/lib/src/http/decrypt.dart
 */
import 'dart:convert';
import 'package:encrypt/encrypt.dart';
import 'package:live_app/services/storage_service.dart';
import 'package:get/get.dart';

abstract class Decrypt {
  ///解密
  static dynamic decrypt(String src) {
    final storage = Get.find<StorageService>();
    String? token = storage.token ?? '';
    assert(token.isEmpty == false);
    String kkkk = token.substring(2, 18);
    final key = Key.fromUtf8(kkkk);
    final iv = IV.fromUtf8(kkkk);
    final encrypter = Encrypter(AES(key, mode: AESMode.cbc));
    final result = encrypter.decrypt64(src, iv: iv);
    return jsonDecode(result);
  }
}
