import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:get/get.dart';
import 'package:live_app/components/diolog/dialog.dart';
import 'package:live_app/views/planet/ai/common/ai_enum.dart';
import 'package:live_app/views/planet/ai/common/ai_tip_dialog_view.dart';
import 'package:live_app/views/planet/ai/common/ai_utils.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';

import '../../../../../services/app_service.dart';
import '../../../../../services/user_service.dart';

class GifVideoPageController extends GetxController {
  final userService = Get.find<UserService>();
  final appService = Get.find<AppService>();
  Uint8List? videoBytes;
  File? file;
  var progress = 0.12.obs;

  RxBool showPlayBox = true.obs;
  RxBool showCenterBtn = true.obs;
  VideoController? playerVC;
  Player? player;

  ///播放结束
  StreamSubscription<bool>? _endSubs;

  @override
  void onInit() {
    _playerInit();
    super.onInit();
  }

  void _playerInit() async {
    final config = PlayerConfiguration(
      muted: false,
      title: '',
      osc: true,
      ready: () {},
    );
    player = Player(configuration: config);
    playerVC = VideoController(player!);
    player?.open(Media('asset:///assets/images/ai/ai_gif.mp4'), play: false);

    ///播放结束监听
    _endSubs = player!.stream.completed.listen((e) {
      if (e) {
        player!.seek(const Duration(seconds: 0)).then((_) {
          player!.play();
        });
      }
    });
  }

  @override
  void onClose() {
    _endSubs?.cancel();
    player?.dispose();
    super.onClose();
  }

  @override
  void onReady() {
    super.onReady();
  }

  uploadMake() {
    // showToast('AI升级维护中');
    if (videoBytes != null && videoBytes!.isNotEmpty) {
      showAlertDialog(
        Get.context!,
        title: "请选择一张清晰人脸照",
        content: const AiTipDialogView(),
        leftText: "不同意",
        rightText: "同意并上传",
        onRightButton: () {
          AiUtils.makeChangeFace(
            aiType: AiType.gifVideo,
            stencilId: "",
            costGold: appService.aiEntrance.rcPrice,
            imageBytes: videoBytes!,
            file: file,
          );
        },
      );
    } else {
      showAlertDialog(
        Get.context!,
        title: "温馨提示",
        message: "先上传人脸照片才可以使用",
      );
    }
  }
}
