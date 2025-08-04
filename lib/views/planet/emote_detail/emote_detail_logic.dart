import 'package:get/get.dart';
import 'package:live_app/services/user_service.dart';

import '../../../http/api/api.dart';
import '../../../model/planet/emoji_model.dart';
import '../../../services/storage_service.dart';
import 'emote_detail_state.dart';

class EmoteDetailLogic extends GetxController {
  final EmoteDetailState state = EmoteDetailState();
  final localStore = Get.find<StorageService>();
  late var domain = localStore.imgDomain ?? '';

  var downloadStatus =
      0; // 0:已购买，直接下载， 1：非VIP需要使用金币购买，2：用户是VIP，直接下载，3：VIP可以下载，需要开通VIP
  final downloadText = "".obs;

  @override
  void onInit() {
    state.emojiId = Get.arguments;
    getEmojiDetail();
    super.onInit();
  }

  void getEmojiDetail() {
    Api.getEmojiInfo(state.emojiId).then((result) {
      state.title.value = result?.title ?? "";

      state.info.value = result ?? EmojiModel();
      getDownloadStatus();
      state.info.refresh();
    });
  }

  buyEmoji() {
    Api.buyEmoji(state.emojiId).then((result) {
      if (result) {
        downloadStatus = 2;
        downloadText.value = "复制下载链接";
      }
    });
  }

  getDownloadStatus() {
    if (state.info.value.canWatch == true) {
      downloadStatus = 0;
      downloadText.value = "复制下载链接";
    } else if (state.info.value.reasonType == 1) {
      final UserService userService = Get.find();
      if (userService.isVipMax) {
        downloadStatus = 2;
        downloadText.value = "复制下载链接";
      } else {
        downloadText.value = "会员下载";
        downloadStatus = 3;
      }
    } else if (state.info.value.reasonType == 2) {
      downloadStatus = 1;
      final price = state.info.value.price!;
      var t = price == 0 ? 'VIP用户下载' : "${price}金币下载";
      downloadText.value = t;
    }
  }

  // return：0：直接下载，1：金币足够购买，执行购买操作，2：充值金币，3：开通VIP
  Future<int> handleDownloadAction() async {
    if (downloadStatus == 1) {
      final UserService userService = Get.find();
      if (userService.checkGold(state.info.value.price!)) {
        await buyEmoji();
        return 1;
      } else {
        return 2;
      }
    } else if (downloadStatus == 2 || downloadStatus == 0) {
      return 0;
    } else if (downloadStatus == 3) {
      return 3;
    } else {
      return -1;
    }
  }
}
