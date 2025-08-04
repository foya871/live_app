import '../../../../components/popup/dialog/base_confirm_dialog.dart';

class ChatClearMessageConfirmDialog extends BaseConfirmDialog {
  ChatClearMessageConfirmDialog({super.onConfirm})
      : super(
          titleText: '温馨提示',
          descText: '确认删除全部消息?',
          confirmText: '确定',
          cancelText: '取消',
        );
}
