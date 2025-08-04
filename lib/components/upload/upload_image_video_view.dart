import 'dart:io';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:live_app/components/diolog/dialog.dart';
import 'package:live_app/components/image_view.dart';
import 'package:live_app/components/upload/upload_utils.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/utils/dialog_utils.dart';
import 'package:live_app/utils/extension.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:tuple/tuple.dart';

import 'upload_enum.dart';
import 'upload_model.dart';

/// 上传图片或者视频组件
class UploadImageVideoView extends StatefulWidget {
  final UploadType type;
  final double width, height, radius; // 宽度、高度、圆角
  final int maxLength; // 最大上传数量
  final double spacing; // 图片间距
  final String defaultAddImage; // 默认添加图片
  final String defaultDeleteImage; // 默认删除图片
  final double deleteImageSize; // 删除图片大小
  final Tuple4<double?, double?, double?, double?>
      deleteImagePositioned; // 删除图片位置
  final BoxFit fit; // 图片填充方式
  final List<String> imageFormat; // 图片格式
  final List<String> videoFormat; // 视频格式
  final bool isUploadImmediately; //是否立即上传
  final bool? permission;
  final Function()? onAddTap; // 添加按钮点击回调
  final Function(UploadType type, List<String> images,
          List<Tuple5<String, String, String, String, String>> video)?
      onSuccessCallback;
  final Function(UploadType type, List<Uint8List> images,
      List<Tuple2<Uint8List, File?>> video)? onCheckCallback;

  const UploadImageVideoView({
    super.key,
    this.type = UploadType.media,
    this.width = 110,
    this.height = 110,
    this.radius = 8,
    this.maxLength = 9,
    this.spacing = 5,
    this.defaultAddImage = AppImagePath.app_default_upload_add,
    this.defaultDeleteImage = AppImagePath.app_default_upload_delete,
    this.deleteImageSize = 20,
    this.deleteImagePositioned = const Tuple4(null, null, null, null),
    this.fit = BoxFit.cover,
    this.imageFormat = const [],
    this.videoFormat = const [],
    this.isUploadImmediately = true,
    this.onAddTap,
    this.onSuccessCallback,
    this.onCheckCallback,
    this.permission,
  });

  @override
  State<UploadImageVideoView> createState() => _UploadImageVideoViewState();
}

class _UploadImageVideoViewState extends State<UploadImageVideoView> {
  ValueNotifier<List<UploadModel>> uploads = ValueNotifier([]);
  var _uploadType = FileType.media;
  List<String> successImages = [];
  List<Tuple5<String, String, String, String, String>> successVideos = [];
  List<Uint8List> checkImages = [];
  List<Tuple2<Uint8List, File?>> checkVideos = [];

  @override
  void initState() {
    initUploadType();
    super.initState();
  }

  initUploadType() {
    if (widget.type == UploadType.media) {
      _uploadType = FileType.media;
    }
    if (widget.type == UploadType.image) {
      _uploadType = FileType.image;
    }
    if (widget.type == UploadType.video) {
      _uploadType = FileType.video;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<UploadModel>>(
      valueListenable: uploads,
      builder: (context, list, child) {
        if (widget.maxLength == 1) {
          /// 显示上传的图片
          return list.isNotEmpty
              ? _buildImageItemView(list.first)
              : _buildAddButtonView(); // 显示添加按钮
        }

        // 多张图片时使用 Wrap
        return Wrap(
          spacing: widget.spacing,
          runSpacing: widget.spacing,
          children: [
            ...list.map((image) => _buildImageItemView(image)),
            if (list.length < widget.maxLength) _buildAddButtonView(),
          ],
        );
      },
    );
  }

  /// 构建添加图片按钮
  Widget _buildAddButtonView() {
    return ImageView(
      src: widget.defaultAddImage,
      width: widget.width,
      height: widget.height,
      borderRadius: BorderRadius.circular(widget.radius),
      fit: BoxFit.fill,
    ).onOpaqueTap(() {
      if (widget.onAddTap != null) {
        widget.onAddTap?.call();
      } else {
        if (widget.permission == true) {
          DialogUtils.showGoldNotEnoughDialog();
          return;
        }
        _pickImageVideo();
      }
    });
  }

  Widget _buildImageItemView(UploadModel model) {
    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned.fill(
            child: ClipRRect(
                borderRadius: BorderRadius.circular(widget.radius),
                child: Image.memory(
                  model.thumbnailImage,
                  width: widget.width,
                  height: widget.height,
                  fit: widget.fit,
                )),
          ),

          //正在上传，显示进度和进度数值
          if (model.status == UploadStatus.uploading && model.progress < 1)
            Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: widget.height / 2,
                    height: widget.height / 2,
                    child: CircularProgressIndicator(
                      value: model.progress,
                      strokeWidth: 3,
                      valueColor: const AlwaysStoppedAnimation(Colors.white),
                    ),
                  ),
                  Text(
                    "${(model.progress * 100).toInt()}%",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12.w,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

          //上传失败，显示重试按钮
          if (model.status == UploadStatus.error)
            Center(
              child: Column(
                children: [
                  IconButton(
                    onPressed: () => _upload(model),
                    icon: Icon(Icons.refresh,
                        color: Colors.white, size: widget.height / 3),
                  ),
                  const Text("点击重试", style: TextStyle(color: Colors.redAccent)),
                ],
              ),
            ),

          // 删除按钮
          Positioned(
            top: widget.deleteImagePositioned.item1 ??
                widget.deleteImageSize / 3,
            left: widget.deleteImagePositioned.item2,
            right: widget.deleteImagePositioned.item3 ??
                widget.deleteImageSize / 3,
            bottom: widget.deleteImagePositioned.item4,
            child: ImageView(
              src: widget.defaultDeleteImage,
              width: widget.deleteImageSize,
              height: widget.deleteImageSize,
            ).onOpaqueTap(() => removeImageOrVideo(model)),
          ),
        ],
      ),
    );
  }

  Future<void> _pickImageVideo() async {
    if (!kIsWeb) {
      if (await Permission.photos.isDenied) {
        await Permission.photos.request();
      }
    }

    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: kIsWeb ? FileType.custom : _uploadType,
      allowMultiple: true,
      allowedExtensions: widget.type == UploadType.image
          ? widget.imageFormat.isNotEmpty
              ? widget.imageFormat
              : null
          : widget.videoFormat.isNotEmpty
              ? widget.videoFormat
              : null,
    );

    if (result == null || result.files.isEmpty) return;
    List<PlatformFile> files = result.files;
    for (var file in files) {
      if (file.size == 0) {
        showToast("未选择文件");
        continue;
      }
      final extension = file.extension?.toLowerCase();
      var fileType = UploadType.media;
      if (widget.type == UploadType.image) {
        if (widget.imageFormat.isNotEmpty &&
            !widget.imageFormat.contains(extension)) {
          showToast("图片格式仅支持：${widget.imageFormat.join('、')}");
          continue;
        } else {
          fileType = UploadType.image;
        }
      } else if (widget.type == UploadType.video) {
        if (widget.videoFormat.isNotEmpty &&
            !widget.videoFormat.contains(extension)) {
          showToast("视频格式仅支持：${widget.videoFormat.join('、')}");
          continue;
        } else {
          fileType = UploadType.video;
        }
      } else {
        fileType = UploadType.media;
      }

      Uint8List? bytes = file.bytes;
      if (bytes == null) {
        showToast("文件读取失败");
        continue;
      }

      UploadModel model = UploadModel(
        type: fileType,
        path: kIsWeb ? "" : file.path ?? "",
        name: file.name,
        status: UploadStatus.queuing,
        progress: 0,
        originBytes: bytes,
        thumbnailImage: bytes,
        // 使用原始字节作为缩略图
        fileSuffix: extension ?? '',
      );
      _upload(model);
    }
  }

  void _upload(UploadModel uploadModel) async {
    uploads.value = [...uploads.value, uploadModel];
    if (uploadModel.type == UploadType.image) {
      checkImages.add(uploadModel.originBytes);
    } else if (uploadModel.type == UploadType.video) {
      checkVideos.add(Tuple2(uploadModel.originBytes, File(uploadModel.path)));
    }
    widget.onCheckCallback?.call(widget.type, checkImages, checkVideos);
    if (!widget.isUploadImmediately) {
      return;
    }
    if (uploadModel.type == UploadType.image) {
      _uploadImage(uploadModel);
    } else if (uploadModel.type == UploadType.video) {
      _uploadVideo(uploadModel);
    }
  }

  ///上传图片
  void _uploadImage(UploadModel uploadModel) async {
    UploadUtils.uploadImage(uploadModel, (progress) {
      uploadModel.status = UploadStatus.uploading;
      uploadModel.progress = progress;
      setState(() {});
    }).then((result) {
      if (result != null) {
        uploadModel.path = result.path;
        uploadModel.status = UploadStatus.success;
        successImages.add(result.path);
      } else {
        uploadModel.status = UploadStatus.error;
      }
      setState(() {});
      widget.onSuccessCallback?.call(widget.type, successImages, successVideos);
    });
  }

  ///上传视频
  void _uploadVideo(UploadModel uploadModel) async {
    UploadUtils.uploadVideo(
      bytes: uploadModel.originBytes,
      title: uploadModel.name,
      duration: 0,
      onProgress: (progress) {
        uploadModel.status = UploadStatus.uploading;
        uploadModel.progress = progress;
        setState(() {});
      },
    ).then((result) {
      if (result != null) {
        uploadModel.status = UploadStatus.success;
        successVideos.add(result);
      } else {
        uploadModel.status = UploadStatus.error;
      }
      setState(() {});
      widget.onSuccessCallback?.call(widget.type, successImages, successVideos);
    });
  }

  ///移除图片或者视频
  void removeImageOrVideo(UploadModel model) {
    UploadModel uploadModel = model;

    if (uploadModel.status == UploadStatus.uploading) {
      final taskId = UploadUtils.generateTaskId(uploadModel.originBytes);
      UploadUtils.cancelUpload(taskId);
      uploadModel.status = UploadStatus.error;
    } else if (uploadModel.status == UploadStatus.success) {
      if (uploadModel.type == UploadType.image) {
        successImages.remove(uploadModel.path);
      } else {
        successVideos.removeWhere((video) => video.item1 == uploadModel.path);
      }
    }

    // 从 `checkImages` 或 `checkVideos` 中移除
    if (uploadModel.type == UploadType.image) {
      checkImages.remove(uploadModel.originBytes);
    } else {
      checkVideos.remove(uploadModel.originBytes);
    }

    // 从上传列表中移除
    uploads.value.remove(uploadModel);

    // 触发 UI 更新
    uploads.value = [...uploads.value];

    // 触发 `onCheckCallback` 以通知外部
    widget.onCheckCallback?.call(widget.type, checkImages, checkVideos);

    // 触发 `onSuccessCallback`
    widget.onSuccessCallback?.call(widget.type, successImages, successVideos);
  }

  @override
  dispose() {
    /// 取消所有正在进行的上传任务
    for (var uploadModel in uploads.value) {
      if (uploadModel.status == UploadStatus.uploading) {
        final taskId = UploadUtils.generateTaskId(uploadModel.originBytes);
        UploadUtils.cancelUpload(taskId);
      }
    }

    /// 清空上传列表，释放资源
    uploads.value.clear();
    uploads.dispose();
    super.dispose();
  }
}
