import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:file_picker/file_picker.dart';
import 'package:live_app/assets/styles.dart';
import 'package:live_app/components/image_view.dart';
import 'package:live_app/generate/app_image_path.dart';

import 'package:live_app/http/http_service.dart';
import 'package:live_app/model/image_upload_resp_model.dart';
import 'package:live_app/model/upload_image/upload_image.dart';
import 'package:live_app/assets/app_color.dart';
import 'package:live_app/utils/color.dart';
import 'package:live_app/utils/extension.dart';

import 'package:live_app/utils/logger.dart';
import 'package:permission_handler/permission_handler.dart';

class ImageUpload extends StatefulWidget {
  const ImageUpload({
    super.key,
    required this.success,
    this.limit = 9,
    this.isVertical,
    this.isImage,
    this.width,
  });

  final int limit;
  final Function success;
  final bool? isVertical;
  final bool? isImage;
  final double? width;

  @override
  State createState() => _ImageUpload();
}

class _ImageUpload extends State<ImageUpload> {
  ValueNotifier<List<UploadImageModel>> images = ValueNotifier([]);
  List<PlatformFile> webFiles = [];
  List<String?> appFiles = [];
  var selectImageNum = 0;

  void getPermission() async {
    if (!kIsWeb) {
      var status = await Permission.photos.request();
      if (!status.isGranted) {
        status = await Permission.storage.request();
      }
      if (status.isGranted) {
        selectImages();
      }
    } else {
      selectImages();
    }
  }

  void selectImages() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      allowMultiple: true,
      type: FileType.image,
    );
    if (result != null) {
      var idx = images.value.length;
      images.value = [
        ...images.value,
        ...result.files.map((v) {
          return UploadImageModel.fromJson({'path': '', 'status': ''});
        }).take(widget.limit - idx)
      ];
      if (kIsWeb) {
        var list = result.files.take(widget.limit).toList();
        webFiles = [...webFiles, ...list];
        for (var i = 0; i < list.length; i++) {
          var bytes = list[i].bytes;
          try {
            ImageUploadRspModel? resp =
                await httpInstance.uploadImage(bytes!, (int count, int total) {
              logger.d("$count/$total");
            });
            images.value[i + idx].path = resp!.fileName!;
            images.value[i + idx].status = 'success';
            images.value = [...images.value];
          } catch (e) {
            images.value[i + idx].path = '';
            images.value[i + idx].status = 'error';
          }
        }
      } else {
        var list = result.paths.take(widget.limit).toList();
        appFiles = [...appFiles, ...list];
        for (var i = 0; i < list.length; i++) {
          Uint8List lll = await File(list[i]!).readAsBytes();

          try {
            ImageUploadRspModel? resp =
                await httpInstance.uploadImage(lll, (int count, int total) {
              logger.d("$count/$total");
            });
            images.value[i + idx].path = resp!.fileName!;
            images.value[i + idx].status = 'success';
            images.value = [...images.value];
          } catch (e) {
            images.value[i + idx].path = '';
            images.value[i + idx].status = 'error';
          }
        }
      }
      var backList = images.value.map((v) {
        return v.path;
      }).toList();
      setState(() {
        selectImageNum = backList.length;
      });
      widget.success(List<String>.from(backList));
    }
  }

  void retransmit(int idx) async {
    if (kIsWeb) {
      var bytes = webFiles[idx].bytes;
      images.value[idx].path = '';
      images.value[idx].status = '';
      images.value = [...images.value];
      try {
        ImageUploadRspModel? resp =
            await httpInstance.uploadImage(bytes!, (int count, int total) {
          logger.d("$count/$total");
        });
        images.value[idx].path = resp!.fileName!;
        images.value[idx].status = 'success';
        images.value = [...images.value];
      } catch (e) {
        images.value[idx].path = '';
        images.value[idx].status = 'error';
      }
    } else {
      images.value[idx].path = '';
      images.value[idx].status = '';
      images.value = [...images.value];
      Uint8List lll = await File(appFiles[idx]!).readAsBytes();
      try {
        ImageUploadRspModel? resp =
            await httpInstance.uploadImage(lll, (int count, int total) {
          logger.d("$count/$total");
        });
        images.value[idx].path = resp!.fileName!;
        images.value[idx].status = 'success';
        images.value = [...images.value];
      } catch (e) {
        images.value[idx].path = '';
        images.value[idx].status = 'error';
      }
    }
  }

  Widget _buildBtn() {
    return Container(
      width: widget.width!.w,
      height: 118.w,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage(
            AppImagePath.community_add_image_btn,
          ),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          Image.asset(
            widget.isImage == true
                ? AppImagePath.community_add_icon
                : AppImagePath.community_add_image,
            width: 40.w,
            height: 40.w,
            fit: BoxFit.fill,
          ),
          Text(
            widget.isImage == true ? '添加视频封面' : '添加图片',
            style: TextStyle(
              color: COLOR.color_282828,
              fontSize: 16.w,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            '$selectImageNum/${widget.limit}',
            style: TextStyle(
              color: COLOR.color_919192,
              fontSize: 14.w,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    ).onOpaqueTap(() {
      getPermission();
    });
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
        valueListenable: images,
        builder: (context, value, child) {
          return Wrap(
            spacing: widget.limit == 9 ? 8.w : 0.w,
            runSpacing: 8.w,
            children: [
              ...value.asMap().entries.map((v) {
                return Stack(
                  children: [
                    Container(
                      width: widget.width!.w,
                      height: 118.w,
                      clipBehavior: Clip.hardEdge,
                      decoration:
                          BoxDecoration(borderRadius: Styles.borderRadius.m),
                      child: ImageView(src: v.value.path!),
                    ),
                    Positioned.fill(
                        child: v.value.status!.isEmpty
                            ? Center(
                                child: Container(
                                  width: widget.width!.w,
                                  height: 118.w,
                                  decoration: BoxDecoration(
                                      color: const Color.fromRGBO(0, 0, 0, 0.4),
                                      borderRadius: Styles.borderRadius.m),
                                  child: Center(
                                    child: Container(
                                      margin: EdgeInsets.all(30.w),
                                      width: 60.w,
                                      height: 60.w,
                                      child: const CircularProgressIndicator(
                                        strokeWidth: 3,
                                        backgroundColor: Colors.white,
                                        valueColor:
                                            AlwaysStoppedAnimation<Color>(
                                                Colors.green),
                                      ),
                                    ),
                                  ),
                                ),
                              )
                            : const SizedBox.shrink()),
                    Positioned(
                        child: v.value.status == 'error'
                            ? Container(
                                width: widget.width!.w,
                                height: 118.w,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                    color: const Color.fromRGBO(0, 0, 0, 0.4),
                                    borderRadius: Styles.borderRadius.m),
                                child: Text(
                                  '点击重传',
                                  style: TextStyle(
                                      color: AppColor.hexColor('#F52443'),
                                      fontSize: 15.w),
                                ),
                              ).onOpaqueTap(() {
                                var index = v.key;
                                retransmit(index);
                              })
                            : const SizedBox.shrink()),
                    v.value.status!.isNotEmpty
                        ? Positioned(
                            right: 5.w,
                            top: 5.w,
                            child: Image.asset(
                              AppImagePath.community_add_delete,
                              width: 18.w,
                              height: 18.w,
                            ).onOpaqueTap(() {
                              var index = v.key;
                              if (kIsWeb) {
                                webFiles.removeAt(index);
                              } else {
                                appFiles.removeAt(index);
                              }
                              images.value.removeAt(index);
                              images.value = [...images.value];
                              var backList = images.value.map((v) {
                                return v.path;
                              }).toList();
                              setState(() {
                                selectImageNum = backList.length;
                              });
                              widget.success(List<String>.from(backList));
                            }))
                        : const SizedBox.shrink()
                  ],
                );
              }),
              value.length < widget.limit
                  ? _buildBtn()
                  : const SizedBox.shrink()
            ],
          );
        });
  }
}
