import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:live_app/http/special_code_pop.dart';
import 'package:live_app/services/storage_service.dart';
import 'package:live_app/utils/consts.dart';
import 'package:restart_app/restart_app.dart';
import 'package:universal_html/html.dart';

abstract class RestartAppDialog {
  static void show({String? msg}) {
    final storageService = Get.find<StorageService>();
    SmartDialog.showLoading(
      msg: msg ?? '',
      animationBuilder: (controller, child, animationParam) {
        return SpecialCodePop(
          title: msg,
          desc: "请点击确定重新初始化app",
          tap: () async {
            await storageService.deleteBox(Consts.generalBoxName);
            if (kIsWeb) {
              window.location.reload();
            } else {
              SmartDialog.dismiss();
              Restart.restartApp();
            }
          },
        );
      },
      alignment: Alignment.center,
    );
  }
}
