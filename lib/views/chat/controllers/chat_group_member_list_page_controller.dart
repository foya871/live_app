import 'package:get/get.dart';
import 'package:tencent_cloud_chat_common/tencent_cloud_chat.dart';
import 'package:tencent_cloud_chat_message/tencent_cloud_chat_group_profile.dart';
import 'package:tencent_cloud_chat_plus/tencent_cloud_chat_plus.dart';

import '../../../components/base_refresh/base_refresh_simple_controller.dart';
import '../../../http/api/api.dart';
import '../../../model/anchor/query_fans_group_member_resp.dart';
import '../../../tencent_cloud/tencent_cloud_chat_extenstion.dart';
import '../../../utils/utils.dart';

///
/// [TencentCloudChatGroupProfile]
///

const _pageSize = 60;

class ChatGroupMemberListPageController
    extends BaseRefreshSimpleController<QueryFansGroupMemberResp>
    with StateMixin<void> {
  late final String groupID;
  late V2TimGroupInfo groupInfo;
  late List<V2TimGroupMemberFullInfo> members;

  @override
  bool get useObs => true;

  @override
  Future<List<QueryFansGroupMemberResp>?> dataFetcher(int page,
          {required bool isRefresh}) =>
      Api.queryBloggerFansGroupMember(
        userId: groupInfo.owner!.intUserId,
        page: page,
        pageSize: _pageSize,
      );

  @override
  bool noMoreChecker(List resp) => resp.length < _pageSize;

  V2TimGroupMemberFullInfo? getInfo(int userId) =>
      members.firstWhereOrNull((e) => e.userID == userId.tencentUserID);

  Future<void> _loadGroupInfo() async {
    final info = await TencentCloudChatPlusUtils.group.getGroupInfo(groupID);
    if (info == null) {
      change(null, status: RxStatus.error());
    } else {
      groupInfo = info;
      members = TencentCloudChatPlusUtils.group.getGroupMemberList(groupID);
      change(null, status: RxStatus.success());
    }
  }

  @override
  void onInit() {
    groupID = Utils.asType<String>(Get.arguments)!;
    _loadGroupInfo();
    super.onInit();
  }
}
