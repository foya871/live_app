/*
 * @Author: zi_qi
 * @Date: 2024-07-19 19:44:59
 * @LastEditors: wdz
 * @LastEditTime: 2025-06-27 11:34:37
 * @Description: 
 */

// import 'package:flutter/foundation.dart';
import 'package:shelf/shelf_io.dart' as shelf_io;
import 'package:shelf_proxy/shelf_proxy.dart';
import 'package:collection/collection.dart';

//前端页面访问本地域名
// ignore: constant_identifier_names
const String localHost = 'localhost';
//前端页面访问本地端口号
// ignore: constant_identifier_names
const int localPort = 5268;
// String api = 'http://118.107.45.22:19901';
String api = 'https://rerfgr.lonshisxxe.work';
//cd ./libs/env   dart run porxy.dart
Future main(List<String> args) async {
  String? host;
  int? port;
  for (final pair in args.slices(2)) {
    if (pair.length != 2) continue;
    final key = pair[0];
    final value = pair[1];
    if (key == '-h' || key == '--host') {
      host = value;
    } else if (key == '-p' || key == '--port') {
      port = int.tryParse(value);
    }
  }

  host ??= localHost;
  port ??= localPort;

  var server = await shelf_io.serve(
    proxyHandler(api),
    host,
    port,
  );

  server.defaultResponseHeaders.add('Access-Control-Allow-Origin', '*');
  server.defaultResponseHeaders.add('Access-Control-Allow-Headers', '*');
  server.defaultResponseHeaders.add('Access-Control-Allow-Methods', '*');
  server.defaultResponseHeaders.add('Access-Control-Allow-Credentials', true);

  print('Serving at http://${server.address.host}:${server.port}');
}
