import 'package:tencent_calls_uikit/src/extensions/call_service.dart';
import 'package:tencent_cloud_chat_common/utils/tencent_cloud_chat_utils.dart';
import 'package:tencent_cloud_uikit_core/tencent_cloud_uikit_core.dart';

import '../../../../../../components/easy_toast.dart';
import '../../../../../../tencent_cloud/tencent_cloud_chat_utils_ex.dart';

// 修改打语音和视频为自定义函数
class ChatCallService extends CallService {
  static final ChatCallService _instance = ChatCallService();

  static ChatCallService get instance => _instance;

  @override
  void onCall(String serviceName, String method, Map<String, dynamic> param) {
    if (serviceName != TUICALLKIT_SERVICE_NAME) {
      return;
    }
    if (method != METHOD_NAME_CALL) {
      return super.onCall(serviceName, method, param);
    }

    final userIDs = param[PARAM_NAME_USERIDS] as List<String>;
    final groupID = param[PARAM_NAME_GROUPID] as String;

    final mediaTypeString = param[PARAM_NAME_TYPE] as String;
    final isGroup = TencentCloudChatUtils.checkString(groupID) != null;
    if (mediaTypeString == TYPE_AUDIO) {
      // assert(false, '语音电话-暂不支持');
      // EasyToast.show('语音电话-暂不支持');
      if (isGroup) {
        assert(false, '群语音电话-暂不支持');
        EasyToast.show('群语音电话-暂不支持');
        return;
      }
      // 腾讯这里有bug，在视频通话接通之后，在消息中点回拨，会变成打语音
      // 这里直接改成打视频..
      // Orz...
      if (userIDs.isEmpty) {
        assert(false, '视频电话用户ID错误');
        EasyToast.show('视频电话用户ID错误');
        return;
      }
      TencentCloudChatUtilsEx.startC2CVideoCallByUserID(userIDs.first);
    } else if (mediaTypeString == TYPE_VIDEO) {
      if (isGroup) {
        assert(false, '群视频电话-暂不支持');
        EasyToast.show('群视频电话-暂不支持');
        return;
      }
      if (userIDs.isEmpty) {
        assert(false, '视频电话用户ID错误');
        EasyToast.show('视频电话用户ID错误');
        return;
      }
      TencentCloudChatUtilsEx.startC2CVideoCallByUserID(userIDs.first);
    } else {
      EasyToast.show('$mediaTypeString-暂不支持');
    }
  }
}
