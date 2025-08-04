import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tencent_cloud_chat_common/components/components_definition/tencent_cloud_chat_component_builder_definitions.dart';
import 'package:tencent_cloud_chat_common/utils/tencent_cloud_chat_utils.dart';
import 'package:tencent_cloud_chat_plus/tencent_cloud_chat_plus.dart';

import '../../../../assets/styles.dart';
import '../../../../components/easy_button.dart';
import '../../../../components/easy_toast.dart';
import '../../../../components/popup/bottomsheet/abstract_bottom_sheet.dart';
import '../../../../components/popup/dialog/future_loading_dialog.dart';
import '../../../../components/safe_state.dart';
import '../../../../generate/app_image_path.dart';
import '../../../../http/api/api.dart';
import '../../../../services/user_service.dart';
import '../../../../tencent_cloud/tencent_cloud_chat_extenstion.dart';
import '../../../../tencent_cloud/tencent_cloud_chat_utils_ex.dart';
import '../../../../utils/color.dart';
import '../../../../utils/enum.dart';
import '../../../../utils/extension.dart';
import '../chat_to_wallet_text_widget.dart';

const _defaultShowText = '恭喜发财，吉祥如意';
const _goldMin = 1;
const _goldMax = 999999;
const _groupRecvMax = 10; // 最多10人

class ChatRedEnvelopeBottomSheet extends AbstractBottomSheet {
  final MessageInputBuilderData inputData;
  ChatRedEnvelopeBottomSheet(this.inputData)
      : super(isScrolledControlled: true);

  @override
  Widget build() => _Widget(inputData: inputData);
}

class _Widget extends StatefulWidget {
  final MessageInputBuilderData inputData;
  const _Widget({required this.inputData});
  @override
  State<_Widget> createState() => _State();
}

class _State extends SafeState<_Widget> {
  final _amountEditController = TextEditingController();
  final _numEditController = TextEditingController();
  final _messageEditController = TextEditingController();
  var _groupRecvTargetOwner = false; // 群红包领取对象
  late final bool _isGroup;
  late final int _groupMemberCount;
  late final int _groupRecvMaxCount;
  late final int _groupOwnerId;

  @override
  void initState() {
    _isGroup =
        TencentCloudChatUtils.checkString(widget.inputData.groupID) != null;
    if (_isGroup) {
      _groupMemberCount = TencentCloudChatPlusUtils.group
          .getGroupMemberList(widget.inputData.groupID!)
          .length;
      _groupRecvMaxCount = min(_groupRecvMax, _groupMemberCount);
      _groupOwnerId = TencentCloudChatPlusUtils.group
              .getGroupOwner(widget.inputData.groupID!)
              ?.userID
              .maybeIntUserId ??
          0;
    } else {
      _groupOwnerId = 0;
      _groupMemberCount = 0;
      _groupRecvMaxCount = 0;
    }
    super.initState();
  }

  @override
  void dispose() {
    _amountEditController.dispose();
    _numEditController.dispose();
    _messageEditController.dispose();
    super.dispose();
  }

  Widget _buildTitle() => Text(
        '发红包',
        style: TextStyle(
          color: COLOR.black,
          fontWeight: FontWeight.w500,
          fontSize: 14.w,
        ),
      );

  Widget _buildTextField({
    required String leadingText,
    String? leadingDescText,
    required TextEditingController controller,
    required String hintText,
    TextInputType? keyboardType,
    List<TextInputFormatter>? inputFormatter,
    int? maxLength,
    ValueCallback<String>? onChanged,
  }) =>
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                leadingText,
                style: TextStyle(
                  color: COLOR.black,
                  fontSize: 17.w,
                  fontWeight: FontWeight.w600,
                ),
              ),
              4.horizontalSpace,
              if (leadingDescText != null)
                Text(
                  leadingDescText,
                  style: TextStyle(color: COLOR.color_909090, fontSize: 14.w),
                ),
            ],
          ),
          6.verticalSpaceFromWidth,
          SizedBox(
            height: 44.w,
            child: TextField(
              controller: controller,
              maxLines: 1,
              keyboardType: keyboardType,
              onChanged: onChanged,
              inputFormatters: inputFormatter,
              cursorColor: COLOR.chatPrimary,
              maxLength: maxLength,
              decoration: InputDecoration(
                enabledBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: COLOR.color_EEEEEE),
                  borderRadius: Styles.borderRadius.all(6.w),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: COLOR.color_EEEEEE),
                  borderRadius: Styles.borderRadius.all(6.w),
                ),
                filled: true,
                fillColor: COLOR.color_EEEEEE,
                hintText: hintText,
                hintStyle: TextStyle(
                  color: COLOR.color_999999,
                  fontSize: 14.w,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          )
        ],
      );

  Widget _buildAmountInput() => _buildTextField(
      leadingText: '红包金额',
      controller: _amountEditController,
      hintText: '请输入金币数量',
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatter: [
        FilteringTextInputFormatter.allow(RegExp(r'^\d{0,6}(\.\d{0,2})?$'))
      ],
      onChanged: (_) {
        setState(() {});
      });

  Widget _buildNumInput() => _buildTextField(
      leadingText: '红包个数',
      leadingDescText: '(本群共$_groupMemberCount人)',
      controller: _numEditController,
      keyboardType: const TextInputType.numberWithOptions(),
      inputFormatter: [FilteringTextInputFormatter.digitsOnly],
      hintText: '填写个数',
      onChanged: (v) {
        if (v.isEmpty) return;
        final n = int.tryParse(v);
        if (n == null) {
          _numEditController.text = '1';
        } else {
          if (n > _groupRecvMaxCount) {
            _numEditController.text = '$_groupRecvMaxCount';
          } else if (n < 0) {
            _numEditController.text = '1';
          }
        }
      });

  Widget _buildMessageInput() => _buildTextField(
        leadingText: '撩骚语',
        controller: _messageEditController,
        hintText: _defaultShowText,
      );

  Widget _buildRecvTarget(
          {required bool selected,
          required String text,
          required VoidCallback onTap}) =>
      Row(
        children: [
          Image.asset(
            selected
                ? AppImagePath.chat_check_enabled
                : AppImagePath.chat_check_disabled,
            width: 18.w,
            height: 18.w,
          ),
          3.horizontalSpace,
          Text(
            text,
            style: TextStyle(
              color: selected ? COLOR.black : COLOR.color_919192,
              fontSize: 14.w,
            ),
          )
        ],
      ).onOpaqueTap(onTap);

  Widget _buildRecvTargetRow() => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '可领取对象',
            style: TextStyle(
              color: COLOR.color_333333,
              fontSize: 17.w,
              fontWeight: FontWeight.w600,
            ),
          ),
          8.verticalSpaceFromWidth,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                '选中可领取对象',
                style: TextStyle(color: COLOR.color_919192),
              ),
              18.horizontalSpace,
              _buildRecvTarget(
                  selected: !_groupRecvTargetOwner,
                  text: '所有成员',
                  onTap: () {
                    setState(() {
                      _groupRecvTargetOwner = false;
                    });
                  }),
              _buildRecvTarget(
                selected: _groupRecvTargetOwner,
                text: '群主',
                onTap: () {
                  setState(() {
                    _numEditController.text = '1';
                    _groupRecvTargetOwner = true;
                  });
                },
              ),
            ],
          ),
        ],
      );

  String get goldLimitTips => '单个红包金额为$_goldMin~$_goldMax金币';

  Widget _buildAmountLimitTips() => Row(
        children: [
          Text(
            goldLimitTips,
            style: TextStyle(color: COLOR.color_A4A4A4, fontSize: 12.w),
          ),
          5.5.horizontalSpace,
          const ChatToWalletTextWidget(),
        ],
      );

  Widget _buildAmount() => Text(
        '¥${(double.tryParse(_amountEditController.text) ?? .0).toStringAsFixed(2)}',
        style: TextStyle(
          color: COLOR.color_333333,
          fontSize: 37.w,
          fontWeight: FontWeight.w600,
        ),
      );

  void _onTapSend() async {
    final amount = double.tryParse(_amountEditController.text);
    if (amount == null || amount < _goldMin || amount > _goldMax) {
      EasyToast.show(goldLimitTips);
      return;
    }
    int recvNum = 1;
    if (_isGroup) {
      final inputNum = int.tryParse(_numEditController.text);
      if (inputNum == null || inputNum <= 0 || inputNum > _groupRecvMaxCount) {
        EasyToast.show('请输入1-$_groupRecvMaxCount');
        return;
      }
      recvNum = inputNum;
    }
    final goldEnough = Get.find<UserService>().checkGold(amount);
    if (!goldEnough) {
      EasyToast.show(goldLimitTips);
      return;
    }
    int? receiveUserId;
    if (_isGroup) {
      if (_groupRecvTargetOwner) {
        receiveUserId = _groupOwnerId;
      }
    } else {
      receiveUserId = widget.inputData.userID?.maybeIntUserId;
    }
    var showText = _messageEditController.text.trim();
    if (showText.isEmpty) showText = _defaultShowText;
    await FutureLoadingDialog.lazy(
      () async {
        final resp = await Api.sendChatRedEnvelope(
          gold: amount,
          groupID: widget.inputData.groupID,
          redEnvelopeNum: recvNum,
          receiveUserId: receiveUserId,
          showText: showText,
        );
        if (resp == null) return;
        await TencentCloudChatUtilsEx.sendSendRedEnvelopeMessage(
          resp,
          userID: widget.inputData.userID,
          groupID: widget.inputData.groupID,
        );
      },
      tips: '发送中...',
    ).showUnsafe();

    Get.back();
  }

  Widget _buildBtn() => EasyButton(
        '塞钱进红包',
        textStyle: TextStyle(
          color: COLOR.white,
          fontSize: 14.w,
          fontWeight: FontWeight.w500,
        ),
        backgroundColor: COLOR.color_FF7E5D,
        borderRadius: Styles.borderRadius.all(19.w),
        width: 260.w,
        height: 38.w,
        enableLoading: false,
        onTap: _onTapSend,
      );

  Widget _buildBalance() => Obx(() => Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '钱包金币: ${(Get.find<UserService>().assets.gold ?? 0).toStringAsFixed(2)}',
            style: TextStyle(
              color: COLOR.color_FDA836,
              fontSize: 14.w,
              fontWeight: FontWeight.w500,
            ),
          ),
          5.5.horizontalSpace,
          EasyButton.child(
            Image.asset(AppImagePath.chat_refresh),
            width: 12.w,
            height: 12.w,
            onTap: () => Get.find<UserService>().updateAPIAssetsInfo(),
            loadingSize: 6.w,
          )
        ],
      ));

  @override
  Widget build(BuildContext context) => Container(
        decoration: BoxDecoration(
          color: COLOR.white,
          borderRadius: Styles.borderRadius.top(18.w),
        ),
        padding: EdgeInsets.only(top: 25.w, left: 12.w, right: 12.w),
        child: SafeArea(
          top: false,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildTitle(),
                25.verticalSpaceFromWidth,
                _buildAmountInput(),
                20.verticalSpaceFromWidth,
                if (_isGroup) _buildNumInput().marginBottom(20.w),
                _buildMessageInput(),
                16.verticalSpaceFromWidth,
                if (_isGroup) _buildRecvTargetRow().marginBottom(20.w),
                _buildAmountLimitTips(),
                28.verticalSpaceFromWidth,
                _buildAmount(),
                17.verticalSpaceFromWidth,
                _buildBtn(),
                18.verticalSpaceFromWidth,
                _buildBalance(),
                25.verticalSpaceFromWidth,
              ],
            ),
          ),
        ),
      );
}
