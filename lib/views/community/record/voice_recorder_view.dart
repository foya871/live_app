import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:get/get_utils/src/extensions/widget_extensions.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/utils/color.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:tencent_cloud_chat_common/tencent_cloud_chat_common.dart';

class VoiceRecorderView extends StatefulWidget {
  const VoiceRecorderView({
    super.key,
    required this.success,
  });

  final Function(String, int) success;

  @override
  State createState() {
    return _VoiceRecorderViewState();
  }
}

class _VoiceRecorderViewState extends State<VoiceRecorderView>
    with SingleTickerProviderStateMixin {
  FlutterSoundRecorder? _recorder;
  bool _isRecording = false;
  String? _filePath;
  int _recordDuration = 0;
  Timer? _timer;
  AnimationController? _animationController;
  Animation<double>? _progressAnimation;

  @override
  void initState() {
    super.initState();
    _recorder = FlutterSoundRecorder();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 60),
    );

    _progressAnimation =
        Tween<double>(begin: 0.0, end: 1.0).animate(_animationController!);

    _initRecorder();
  }

  @override
  void dispose() {
    _recorder?.closeRecorder();
    _animationController?.dispose();
    super.dispose();
  }

  /// 初始化录音器
  Future<void> _initRecorder() async {
    await _recorder?.openRecorder();
    await Permission.microphone.request();
    await Permission.storage.request();
  }

  /// 开始录音
  Future<void> _startRecording() async {
    if (await Permission.microphone.isGranted) {
      Directory tempDir = await getTemporaryDirectory();
      _filePath = '${tempDir.path}/recording.aac';

      await _recorder?.startRecorder(
        toFile: _filePath,
        codec: Codec.aacADTS,
      );

      setState(() {
        _isRecording = true;
        _recordDuration = 0;
      });

      _animationController?.forward(); // 进度条 60s 填满

      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        if (_recordDuration >= 60) {
          _stopRecording(); // **改成 60s 停止，而不是 50s**
        } else {
          setState(() {
            _recordDuration++;
          });
        }
      });
    }
  }

  /// 停止录音并上传
  Future<void> _stopRecording() async {
    await _recorder?.stopRecorder();
    _timer?.cancel();

    setState(() {
      _isRecording = false;
    });

    _animationController?.stop();
    _uploadRecording();
  }

  void _uploadRecording() {
    if (_filePath != null) {
      widget.success(_filePath ?? '', _recordDuration);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: _startRecording,
      onLongPressUp: _stopRecording,
      child: Column(
        children: <Widget>[
          Text(
            _isRecording ? '${_recordDuration}s' : '按住说话，上滑取消',
            style: TextStyle(
              color: _isRecording ? COLOR.black : COLOR.color_919192,
              fontSize: _isRecording ? 18.w : 14.w,
              fontWeight: FontWeight.w500,
            ),
          ),
          Stack(
            children: <Widget>[
              Stack(
                alignment: Alignment.center,
                children: <Widget>[
                  SizedBox(
                    width: 104.w,
                    height: 104.w,
                    child: CircularProgressIndicator(
                      value: 1.0,
                      strokeWidth: 9.w,
                      backgroundColor: COLOR.color_eafafb,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                          COLOR.color_eafafb),
                    ),
                  ),
                  SizedBox(
                    width: 100.w,
                    height: 100.w,
                    child: CircularProgressIndicator(
                      value: _isRecording ? _progressAnimation?.value : 0,
                      strokeWidth: 4.w,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                          COLOR.color_27d4d0),
                    ),
                  ),
                  Image.asset(
                    AppImagePath.community_voice_recorder_bg,
                    width: 45.w,
                    height: 45.w,
                  ),
                ],
              ),
              !_isRecording
                  ? Image.asset(
                      AppImagePath.community_voice_release,
                      width: 104.w,
                      height: 104.w,
                    )
                  : const SizedBox.shrink(),
            ],
          ).marginOnly(top: 24.w),
        ],
      ),
    );
  }
}
