import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:flutter_sound/public/flutter_sound_player.dart';
import 'package:get/get.dart';
import 'package:live_app/components/upload/upload_utils.dart';
import 'package:live_app/http/api/api.dart';
import 'package:live_app/utils/logger.dart';
import 'package:live_app/utils/utils.dart';
import 'package:tuple/tuple.dart';

import '../../../../model/anchor/set_up_messages_model.dart';

class MessageGroupPageController extends GetxController {
  List<SetUpMessagesModel> originalMessages = []; // 原始数据
  RxList<SetUpMessagesModel> messages = <SetUpMessagesModel>[].obs; // 当前消息列表
  List<TextEditingController> textControllers = []; // 文本输入控制器
  final FlutterSoundPlayer _player = FlutterSoundPlayer();
  String domain = "";
  bool isPlaying = false;

  @override
  void onReady() {
    super.onReady();
    init();
  }

  init() async {
    getMessages();
    await _player.openPlayer();
  }

  /// **获取消息组列表**
  void getMessages() async {
    Api.fetchSetUpMessages().then((response) {
      Tuple2<String, List<SetUpMessagesModel>> tuple = response;
      if (tuple.item1.isNotEmpty) {
        domain = tuple.item1;
      }
      if (tuple.item2.isNotEmpty) {
        originalMessages
            .assignAll(tuple.item2.map((e) => e.copyWith()).toList());
        messages.assignAll(tuple.item2);
        textControllers = tuple.item2
            .map((e) => TextEditingController(text: e.title))
            .toList();
      }
    });
  }

  /// **添加新消息**
  void addNewMessage() {
    if (messages.length < 10) {
      messages.add(SetUpMessagesModel(id: "new", type: 1));
      textControllers.add(TextEditingController(text: ""));
    }
  }

  /// **切换消息类型**
  void toggleMessageType(int index) {
    messages[index].type = messages[index].type == 1 ? 2 : 1;
    if (messages[index].type == 1 &&
        messages[index].title.toString().endsWith('.aac')) {
      messages[index].title = "";
    }
    messages.refresh();
  }

  /// **保存消息组**
  Future<void> saveMessages() async {
    for (int i = 0; i < messages.length; i++) {
      messages[i].title = textControllers[i].text.trim();
    }

    List<SetUpMessagesModel> addList = [];
    List<SetUpMessagesModel> updateList = [];

    for (var message in messages) {
      if (message.id == 'new') {
        addList.add(message); // 新增数据
      } else {
        // 查找原始消息
        var originalMessage = originalMessages
            .firstWhereOrNull((element) => element.id == message.id);
        // 如果原始消息存在且有变动，则加入 updateList
        if (originalMessage != null &&
            (message.title != originalMessage.title ||
                message.path != originalMessage.path ||
                message.type != originalMessage.type)) {
          updateList.add(message);
        }
      }
    }

    // 只有当有新增或更新的数据时，才执行上传
    if (addList.isNotEmpty || updateList.isNotEmpty) {
      await _uploadMessages(addList, updateList);
    }
    Get.back();
  }

  /// **上传新增和修改的消息**
  Future<void> _uploadMessages(List<SetUpMessagesModel> addList,
      List<SetUpMessagesModel> updateList) async {
    for (var message in addList) {
      bool success = await Api.addSetUpMessages(
        title: message.type == 1 ? message.title ?? "" : message.path ?? "",
        type: message.type ?? 1,
        second: message.type == 1 ? 0 : message.second ?? 0,
        size: message.size ?? 0,
        md5: message.md5 ?? "",
      );
      if (success) {
        logger.d("新增消息成功: ${message.toJson()}");
      }
    }

    for (var message in updateList) {
      bool success = await Api.editSetUpMessages(
        id: message.id ?? "",
        title: message.type == 1 ? message.title ?? "" : message.path ?? "",
        type: message.type ?? 1,
        second: message.type == 1 ? 0 : message.second ?? 0,
        size: message.size ?? 0,
        md5: message.md5 ?? "",
      );
      if (success) {
        logger.d("更新消息成功: ${message.toJson()}");
      }
    }
  }

  /// **播放语音**
  playAudio(String path) async {
    if (path.isEmpty) {
      return;
    }
    path = "$domain/$path";
    if (isPlaying) {
      await _player.stopPlayer();
      return;
    }
    isPlaying = true;
    await _player.startPlayer(
      fromURI: path,
      codec: Codec.aacADTS,
      whenFinished: () {
        isPlaying = false;
      },
    );
  }
}
