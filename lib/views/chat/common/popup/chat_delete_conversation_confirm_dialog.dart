import '../../../../components/popup/dialog/base_confirm_dialog.dart';

class ChatDeleteConversationConfirmDialog extends BaseConfirmDialog {
  ChatDeleteConversationConfirmDialog({super.onConfirm})
      : super(
          titleText: '温馨提示',
          descText: '确认删除会话?',
          confirmText: '确定',
          cancelText: '取消',
        );
}
