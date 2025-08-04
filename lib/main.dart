/*
 * @Author: wangdazhuang
 * @Date: 2024-08-15 17:14:24
 * @LastEditTime: 2025-03-11 20:47:17
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /live_app/lib/main.dart
 */

import 'package:live_app/app.dart';
import 'package:live_app/app_prepare.dart';
import 'package:flutter/material.dart';
import 'package:media_kit/media_kit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  MediaKit.ensureInitialized();
  FlutterError.onError = (FlutterErrorDetails details) {};
  await AppPrepare.init();
  runApp(const MainApp());
}
