import 'dart:async';
import 'dart:io';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:get/get.dart';
import 'package:live_app/assets/app_color.dart';
import 'package:live_app/components/app_bg_view.dart';
import 'package:live_app/components/text_view.dart';
import 'package:live_app/utils/extension.dart';
import 'package:path_provider/path_provider.dart';

class VoiceRecordingScreen extends StatefulWidget {
  final String title;
  final int time;
  final Function(String, int)? onCancel;
  final Function(String, int)? onConfirm;

  const VoiceRecordingScreen({
    super.key,
    required this.title,
    this.onCancel,
    this.onConfirm,
    this.time = 30,
  });

  @override
  State<VoiceRecordingScreen> createState() => _VoiceRecordingScreenState();
}

class _VoiceRecordingScreenState extends State<VoiceRecordingScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  final FlutterSoundRecorder _recorder = FlutterSoundRecorder();
  bool _isRecorderInitialized = false;
  int _remainingTime = 30;
  Timer? _timer;
  int isRecording = 0; // 0: 初始, 1: 录音中, 2: 录音完成
  String? _filePath;

  @override
  void initState() {
    _remainingTime = widget.time;
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: _remainingTime),
    );

    _initRecorder();
  }

  /// **初始化录音器**
  Future<void> _initRecorder() async {
    _filePath = await _getFilePath();
    await _recorder.openRecorder();
    _isRecorderInitialized = true;
  }

  /// **获取录音存储路径**
  Future<String> _getFilePath() async {
    final dir = await getTemporaryDirectory();
    final voiceDir = Directory("${dir.path}/voice");

    // 确保 voice 目录存在
    if (!voiceDir.existsSync()) {
      voiceDir.createSync(recursive: true);
    }

    // 生成文件路径
    final milliseconds = DateTime.now().millisecondsSinceEpoch;
    return "${voiceDir.path}/$milliseconds.aac";
  }

  /// **开始录音**
  void _startRecording() async {
    if (!_isRecorderInitialized) return;
    setState(() {
      isRecording = 1;
      _remainingTime = 0;
    });

    await _recorder.startRecorder(toFile: _filePath);
    _animationController.forward(from: 0);

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingTime < widget.time) {
        setState(() {
          _remainingTime++;
        });
      } else {
        _stopRecording();
      }
    });
  }

  /// **停止录音**
  void _stopRecording() async {
    if (!_isRecorderInitialized) return;
    await _recorder.stopRecorder();
    setState(() {
      isRecording = 2;
    });
    _animationController.stop();
    _timer?.cancel();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _timer?.cancel();
    _recorder.closeRecorder();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppBgView(
      backgroundColor: AppColor.white,
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(18.w),
        topRight: Radius.circular(18.w),
      ),
      child: Column(
        children: [
          12.verticalSpace,
          Container(
              height: 4.w,
              color: AppColor.color_e2e2e2,
              margin: EdgeInsets.symmetric(horizontal: 100.w)),
          15.verticalSpace,
          _buildTitleView(),
          15.verticalSpace,
          Container(height: 1.w, color: AppColor.color_F0F0F0),
          50.verticalSpace,
          Center(
            child: GestureDetector(
              onLongPressStart: (_) => _startRecording(),
              onLongPressEnd: (_) => _stopRecording(),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextView(
                      text: isRecording == 0 ? "" : "${_remainingTime}s",
                      fontSize: 14.w,
                      color: Colors.black),
                  25.verticalSpace,
                  AnimatedBuilder(
                    animation: _animationController,
                    builder: (context, child) {
                      return CustomPaint(
                        size: Size(100.w, 100.w),
                        painter: ProgressPainter(
                          isRecording == 1 || isRecording == 2
                              ? _animationController.value
                              : 0,
                        ),
                      );
                    },
                  ),
                  20.verticalSpace,
                  TextView(
                    text: isRecording == 1
                        ? "松开后停止录音"
                        : isRecording == 2
                            ? "录音已完成，长按重录"
                            : "长按开始录音",
                    fontSize: 12.w,
                    color: AppColor.color_919192,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  _buildTitleView() {
    return Row(
      children: [
        GestureDetector(
            onTap: () {
              if (widget.onCancel != null) {
                widget.onCancel?.call(_filePath ?? "", _remainingTime);
              } else {
                File file = File(_filePath ?? "");
                if (file.existsSync()) {
                  file.delete();
                }
                Get.back();
              }
            },
            child: TextView(
                text: "取消", color: AppColor.color_919192, fontSize: 14.w)),
        const Spacer(),
        TextView(
            text: widget.title,
            color: AppColor.black,
            fontSize: 16.w,
            fontWeight: FontWeight.w600),
        const Spacer(),
        GestureDetector(
            onTap: () {
              widget.onConfirm?.call(_filePath ?? "", _remainingTime);
              Get.back();
            },
            child: TextView(
                text: "确定", color: AppColor.color_27d4d0, fontSize: 14.w)),
      ],
    ).marginHorizontal(15.w);
  }
}

/// **进度条绘制**
class ProgressPainter extends CustomPainter {
  final double progress;

  ProgressPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    Paint bgPaint = Paint()
      ..color = AppColor.color_eafafb
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8;
    Paint progressPaint = Paint()
      ..color = AppColor.color_27d4d0
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8
      ..strokeCap = StrokeCap.round;
    Offset center = Offset(size.width / 2, size.height / 2);
    double radius = size.width / 2;
    canvas.drawCircle(center, radius, bgPaint);
    double sweepAngle = 2 * pi * progress;
    canvas.drawArc(Rect.fromCircle(center: center, radius: radius), -pi / 2,
        sweepAngle, false, progressPaint);
    Paint innerCirclePaint = Paint()..color = AppColor.color_27d4d0;
    canvas.drawCircle(center, radius * 0.4, innerCirclePaint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}
