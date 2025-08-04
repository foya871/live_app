import 'package:flutter/services.dart';
import 'package:live_app/components/diolog/dialog.dart';

import '../components/easy_toast.dart';
import 'logger.dart';

abstract class AppUtils {
  ///复制到粘贴板
  static Future<bool> copyToClipboard(String content) async {
    try {
      if (content.isNotEmpty) {
        await Clipboard.setData(ClipboardData(text: content));
        showToast("复制成功");
        return true;
      }
    } catch (e) {
      return false;
    }
    return false;
  }

  ///获取粘贴板的内容
  static Future<String> paste() async {
    var clipboardData = await Clipboard.getData(Clipboard.kTextPlain);
    return clipboardData?.text ?? '';
  }

//复制内容
  static Future<void> copy(String? text, {bool allowEmpty = false}) async {
    if (allowEmpty) {
      text ??= '';
    } else {
      if (text == null || text.isEmpty) {
        return;
      }
    }
    try {
      await Clipboard.setData(ClipboardData(text: text));
      EasyToast.show('复制成功');
    } catch (e) {
      logger.d('copy fail $text');
    }
  }
}
