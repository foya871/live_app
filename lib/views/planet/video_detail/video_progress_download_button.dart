import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:live_app/components/diolog/dialog.dart';
import 'package:live_app/routes/app_routes_jump.dart';
import 'package:live_app/utils/enum.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/utils/m3u8_download/m3u8_download_notify_state.dart';
import '../../../components/easy_toast.dart';
import '../../../components/popup/dialog/video_downloaded_dialog.dart';
import '../../../components/popup/dialog/video_in_waiting_dialog.dart';
import '../../../generate/app_image_path.dart';
import '../../../model/play/video_detail_model.dart';
import '../../../services/user_service.dart';
import '../../../utils/m3u8_download/m3u8_download_notify.dart';
import '../../../utils/m3u8_download/m3u8_downloader_manager.dart';

class VideoProgressDownloadButton extends StatefulWidget {
  final VideoDetail detail;
  final VoidCallback? buyTap;
  const VideoProgressDownloadButton(
      {super.key, required this.detail, this.buyTap});

  @override
  State<StatefulWidget> createState() => _State();
}

class _State extends State<VideoProgressDownloadButton> {
  late ValueNotifier<M3u8DownloadNotify> _notifier;

  @override
  void initState() {
    _notifier = M3u8DownloadManager.getNotifierAlways(
      widget.detail.videoId ?? 0,
    );
    super.initState();
  }

  VideoDetail get model => widget.detail;

  void _onTap() {
    if (model.canWatch == false) {
      final type = model.reasonType ?? VideoReasonTypeValueEnum.VIP;
      final ass = Get.find<UserService>().assets.gold ?? 0;
      final videoPrice = model.price ?? 0;
      if (type == VideoReasonTypeValueEnum.NeedPay) {
        if (ass < videoPrice) {
          showAlertDialog(Get.context!,
              title: '余额不足,完整版视频需要${videoPrice.toStringAsShort()}金币才能下载',
              rightText: "充值",
              onRightButton: () => Get.toWallet());
          return;
        }
        widget.buyTap?.call();
        return;
      }
      showAlertDialog(Get.context!,
          title: '完整版视频需要成为VIP会员才能下载',
          rightText: "开通VIP",
          onRightButton: () => Get.toVip());

      return;
    }
    if (GetPlatform.isWeb) {
      SmartDialog.showToast("仅安卓版本支持,请下载安卓客户端!", alignment: Alignment.center);
      return;
    }
    //原生下载
    if (model.videoUrl!.isEmpty) return;
    final videoId = widget.detail.videoId!;
    final record = M3u8DownloadManager.getRecord(videoId);
    if (record != null) {
      if (record.isSuccess) {
        VideoDownloadedDialog(onConfirm: () => _registerDownload()).show();
        return;
      } else if (record.isWaiting) {
        VideoInWaitingDialog().show();
        return;
      } else {
        // 之前失败直接下载
      }
    }
    _registerDownload();
  }

  void _registerDownload() {
    final notifier = M3u8DownloadManager.registerByDetail(widget.detail);
    if (notifier != null) {
      setState(() {
        _notifier = notifier;
      });
      EasyToast.show('添加任务成功');
    } else {
      EasyToast.show('添加任务失败');
    }
  }

  Widget _buildDownload() {
    final textStyle = TextStyle(
      fontSize: 12.w,
      color: const Color(0xffb9b9b9),
    );
    return ValueListenableBuilder<M3u8DownloadNotify>(
      valueListenable: _notifier,
      builder: (context, _, __) {
        final value = _notifier.value;
        double progress = .0;
        String? text;
        if (value.state.isNone) {
          text = '下载';
        } else if (value.state.isWaiting) {
          text = '等待中';
        } else if (value.state.isDownloading) {
          progress = value.progress ?? 0;
        } else if (value.state.isSuccess) {
          text = '已下载';
        } else {
          text = '下载失败';
        }
        return Text(
          text ?? '${(progress * 100).toStringAsFixed(2)}%',
          style: textStyle,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset(AppImagePath.player_download, width: 18.w, height: 18.w),
        3.verticalSpace,
        _buildDownload(),
      ],
    ).onTap(_onTap);
  }
}
