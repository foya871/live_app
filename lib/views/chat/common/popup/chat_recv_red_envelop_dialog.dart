import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../components/circle_image.dart';
import '../../../../components/easy_toast.dart';
import '../../../../components/popup/dialog/abstract_dialog.dart';
import '../../../../components/popup/dialog/future_loading_dialog.dart';
import '../../../../generate/app_image_path.dart';
import '../../../../http/api/api.dart';
import '../../../../model/chat/chat_models.dart';
import '../../../../routes/app_routes_jump.dart';
import '../../../../tencent_cloud/tencent_cloud_chat_utils_ex.dart';
import '../../../../utils/color.dart';
import '../../../../utils/enum.dart';
import '../../../../utils/extension.dart';

class ChatRecvRedEnvelopDialog extends AbstractDialog {
  final RedEnvelopeInfoResp model;
  final String? userID;
  final String? groupID;
  ChatRecvRedEnvelopDialog(this.model, {this.userID, this.groupID})
      : super(backgroundColor: COLOR.transparent);
  @override
  Widget build() => _Widget(
        model,
        userID: userID,
        groupID: groupID,
      );
}

class _Widget extends StatefulWidget {
  final String? userID;
  final String? groupID;
  final RedEnvelopeInfoResp model;
  const _Widget(this.model, {this.userID, this.groupID});

  @override
  State<_Widget> createState() => _WidgetState();
}

class _WidgetState extends State<_Widget> {
  late RedEnvelopeModel model;

  @override
  void initState() {
    model = widget.model;
    super.initState();
  }

  Future<void> _onTap() => FutureLoadingDialog.lazy(
        () async {
          final resp = await Api.recvChatRedEnvelope(widget.model.id);
          if (resp == null) return;
          EasyToast.show('领取成功');
          model = resp;
          await TencentCloudChatUtilsEx.sendRecvRedEnvelopeMessage(
            model: resp,
            userID: widget.userID,
            groupID: widget.groupID,
          );
          Get.back();
        },
        tips: '领取中...',
      ).showUnsafe();

  Widget _buildAvatar() => CircleImage.network(widget.model.avatar, size: 84.w);

  Widget _buildSender() {
    String text = '';
    if (widget.model.redType == ChatRedEnvelopeTypeEnum.user) {
      text = '${widget.model.nickName} 发出的';
    } else if (widget.model.redType == ChatRedEnvelopeTypeEnum.group) {
      text = '${widget.model.nickName} 发出的';
      if (widget.model.receiveType == ChatRedEnvelopeGroupRecvTypeEnum.owner) {
        text += '群主专属红包';
      }
    }
    return Text(
      text,
      style: TextStyle(
        color: COLOR.white,
        fontSize: 14.w,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Widget _buildGoldRed() => Text(
        '金币红包',
        style: TextStyle(
          color: COLOR.color_FFBD78,
          fontSize: 24.w,
          fontWeight: FontWeight.w600,
        ),
      );

  Widget _buildToDetail() => Text(
        '查看领取详情',
        style: TextStyle(
          color: COLOR.white,
          fontSize: 14.w,
          fontWeight: FontWeight.w600,
          decoration: TextDecoration.underline,
          decorationColor: COLOR.white,
        ),
      ).onTap(() => Get.toChatRedEnvelopeDetailById(widget.model.id));

  @override
  Widget build(BuildContext context) => Container(
        decoration: const BoxDecoration(
          color: COLOR.transparent,
          image: DecorationImage(
            image: AssetImage(AppImagePath.chat_recv_red_envelope_bg),
          ),
        ),
        padding: EdgeInsets.only(top: 40.w, bottom: 22.w),
        width: 294.w,
        height: 383.w,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                _buildAvatar(),
                13.verticalSpaceFromWidth,
                _buildSender(),
                2.verticalSpaceFromWidth,
                _buildGoldRed(),
              ],
            ),
            _buildToDetail(),
          ],
        ),
      ).onOpaqueTap(_onTap);
}
