import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../assets/styles.dart';
import '../../../components/base_refresh/base_refresh_tab_key.dart';
import '../../../components/base_refresh/base_refresh_tab_widget.dart';
import '../../../components/divider/default_divider.dart';
import '../../../components/no_more/no_data_sliver_list.dart';
import '../../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import '../../../utils/color.dart';
import '../../../utils/extension.dart';
import '../common/chat_red_envelope_record_cell.dart';
import '../controllers/chat_red_envelope_record_page_controller.dart';

class ChatRedEnvelopeRecordPage
    extends GetView<ChatRedEnvelopeRecordPageController> {
  const ChatRedEnvelopeRecordPage({super.key});

  AppBar _buildAppBar() => AppBar(title: const Text('红包记录'));

  Widget _buildTabBar() => TabBar(
        tabs: controller.tabs.map((e) => Text(e)).toList(),
        indicator: EasyFixedIndicator(
          color: COLOR.color_27d4d0,
          borderRadius: Styles.borderRadius.all(1.w),
          height: 1.8.w,
          width: 26.1.w,
        ),
        indicatorPadding: EdgeInsets.only(bottom: -6.w),
        dividerColor: COLOR.transparent,
        labelStyle: TextStyle(
          color: COLOR.color_27d4d0,
          fontSize: 14.w,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: TextStyle(
          color: COLOR.color_666665,
          fontSize: 14.w,
        ),
        tabAlignment: TabAlignment.center,
      );

  Widget _buildTabBarView() => TabBarView(
        children: controller.tabs.mapIndexed((i, _) {
          final tabKey = BaseRefreshTabIndexKey(i);
          final isSend = i == controller.tabIndexSend;
          return BaseRefreshTabWidget(
            controller,
            tabKey: tabKey,
            child: CustomScrollView(
              slivers: [
                Obx(() {
                  final data = controller.getData(tabKey);
                  final dataInited = controller.dataInited(tabKey);
                  return NoDataSliverList.separated(
                    itemCount: data.length,
                    itemBuilder: (ctx, i) => ChatRedEnvelopeRecordCell(
                      data[i],
                      isSend: isSend,
                    ),
                    separatorBuilder: (ctx, i) => const DefaultDivider(),
                    noData: dataInited,
                  );
                })
              ],
            ),
          ).keepAlive;
        }).toList(),
      );

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: _buildAppBar(),
        body: DefaultTabController(
          length: controller.tabs.length,
          child: Column(
            children: [
              _buildTabBar(),
              20.verticalSpaceFromWidth,
              Expanded(child: _buildTabBarView()),
            ],
          ).baseMarginLtr,
        ),
      );
}
