import 'package:get/get.dart';
import 'package:json2dart_safe/json2dart.dart';
import 'package:live_app/services/storage_service.dart';

class AudioCdnModel {
  final String domain;

  Future<void> saveToStorage() =>
      Get.find<StorageService>().setChatSoundDomain(domain);

  AudioCdnModel.fromJson(Map<String, dynamic> json)
      : domain = json.asString('domain');

  static dynamic toBean(dynamic json) => AudioCdnModel.fromJson(json);
}
