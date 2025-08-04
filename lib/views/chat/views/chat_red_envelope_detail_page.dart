import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../assets/styles.dart';
import '../../../components/base_page/base_error_widget.dart';
import '../../../components/base_page/base_loading_widget.dart';
import '../../../components/circle_image.dart';
import '../../../components/divider/default_divider.dart';
import '../../../routes/app_routes_jump.dart';
import '../../../routes/routes.dart';
import '../../../utils/color.dart';
import '../../../utils/enum.dart';
import '../../../utils/extension.dart';
import '../common/chat_red_envelope_info_cell.dart';
import '../controllers/chat_red_envelope_detail_page_controller.dart';

class ChatRedEnvelopeDetailPage
    extends GetView<ChatRedEnvelopeDetailPageController> {
  const ChatRedEnvelopeDetailPage({super.key});

  AppBar _buildAppBar() => AppBar(
        actions: [
          Text(
            '红包记录',
            style: TextStyle(
              color: COLOR.color_282828,
              fontSize: 14.w,
              fontWeight: FontWeight.w500,
            ),
          ).onTap(() => Get.toNamed(Routes.chatRedEnvelopRecord)),
          14.horizontalSpace,
        ],
      );

  Widget _buildAvatar() => CircleImage.network(
        controller.model.avatar,
        size: 84.w,
        onTap: () => Get.toUserMainHome(controller.model.userId),
      );

  Widget _buildSender() {
    String text = '${controller.model.nickName} 发出的';
    final redType = controller.model.redType;
    if (redType == ChatRedEnvelopeTypeEnum.group &&
        controller.model.receiveType ==
            ChatRedEnvelopeGroupRecvTypeEnum.owner) {
      text += '群主专属';
    }
    text += '金币红包';
    return Text(
      text,
      style: TextStyle(
        color: COLOR.color_B0B0B0,
        fontSize: 15.w,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  Widget _buildGold() => Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            controller.model.gold.toStringAsFixed(2),
            style: TextStyle(
              color: COLOR.color_FFBD78,
              fontSize: 28.w,
              fontWeight: FontWeight.w500,
            ),
          ),
          3.horizontalSpace,
          Text(
            '金币',
            style: TextStyle(
              color: COLOR.color_B0B0B0,
              fontSize: 15.w,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      );

  Widget _buildShowText() => Container(
        decoration: BoxDecoration(
          color: COLOR.color_EEEEEE,
          borderRadius: Styles.borderRadius.all(6.w),
        ),
        padding: EdgeInsets.symmetric(vertical: 13.w),
        width: double.infinity,
        alignment: Alignment.center,
        child: Text(
          '聊骚语: ${controller.model.showText}',
          style: TextStyle(
            color: COLOR.color_999999,
            fontSize: 14.w,
            fontWeight: FontWeight.w500,
          ),
        ),
      );

  Widget _buildRecvInfo() => Text(
      '已领取${controller.model.receivedNum}/${controller.model.redEnvelopeNum}，共${controller.model.receivedGold.toStringAsFixed(2)}/${controller.model.gold.toStringAsFixed(2)} 金币');

  Widget _buildHead() => Column(
        children: [
          20.verticalSpaceFromWidth,
          _buildAvatar(),
          13.verticalSpaceFromWidth,
          _buildSender(),
          9.verticalSpaceFromWidth,
          _buildGold(),
          12.verticalSpaceFromWidth,
          _buildShowText(),
          22.verticalSpaceFromWidth,
          _buildRecvInfo(),
          15.verticalSpaceFromWidth,
        ],
      );

  Widget _buildBody() => CustomScrollView(
        slivers: [
          _buildHead().sliver,
          SliverList.separated(
            itemCount: controller.model.receiveUserInfos.length,
            itemBuilder: (ctx, i) => ChatRedEnvelopeInfoCell(
              controller.model.receiveUserInfos[i],
              redType: controller.model.redType,
            ),
            separatorBuilder: (ctx, i) => DefaultDivider(marginLeft: 46.w),
          ),
        ],
      ).baseMarginLtr;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: _buildAppBar(),
        body: controller.obx(
          (_) => _buildBody(),
          onLoading: const BaseLoadingWidget(),
          onError: (_) => BaseErrorWidget(onTap: controller.fetchInfo),
        ),
      );
}
