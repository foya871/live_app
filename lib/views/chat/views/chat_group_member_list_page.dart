import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/utils/extension.dart';

import '../../../components/base_page/base_loading_widget.dart';
import '../../../components/base_refresh/base_refresh_simple_widget.dart';
import '../../../components/divider/default_divider.dart';
import '../../../components/no_more/no_data_sliver_list.dart';
import '../common/chat_group_member_tile.dart';
import '../controllers/chat_group_member_list_page_controller.dart';

class ChatGroupMemberListPage
    extends GetView<ChatGroupMemberListPageController> {
  const ChatGroupMemberListPage({super.key});
  AppBar _buildAppBar() => AppBar(
        title: Text(
          '${controller.groupInfo.groupName ?? ''} (${controller.members.length - 1})', // 减去群主
        ),
      );

  Widget _buildBody() => Scaffold(
        appBar: _buildAppBar(),
        body: BaseRefreshSimpleWidget(
          controller,
          child: CustomScrollView(
            slivers: [
              Obx(() {
                return NoDataSliverList.separated(
                  itemCount: controller.data.length,
                  itemBuilder: (ctx, i) => ChatGroupMemberTile(
                    model: controller.data[i],
                    info: controller.getInfo(controller.data[i].userId),
                  ).marginSymmetric(vertical: 14.w),
                  separatorBuilder: (ctx, i) =>
                      DefaultDivider(thickness: 2, marginLeft: 45.w),
                  noData: controller.dataInited,
                );
              })
            ],
          ).baseMarginHorizontal,
        ),
      );

  @override
  Widget build(BuildContext context) => controller.obx(
        (_) => _buildBody(),
        onLoading: const BaseLoadingWidget(),
        onError: (_) => Scaffold(
          appBar: AppBar(title: const Text('粉丝团列表')),
        ),
      );
}
