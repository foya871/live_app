import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:live_app/components/diolog/dialog.dart';
import 'package:live_app/components/diolog/loading/loading_view.dart';
import 'package:live_app/components/upload/upload_enum.dart';
import 'package:live_app/components/upload/upload_model.dart';
import 'package:live_app/components/upload/upload_utils.dart';
import 'package:live_app/http/api/api.dart';
import 'package:live_app/utils/vip_utils.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:tuple/tuple.dart';

import '../../../../services/user_service.dart';

class EditUserinfoPageController extends GetxController {
  final userService = Get.find<UserService>();
  TextEditingController nicknameController = TextEditingController();
  TextEditingController ageController = TextEditingController();
  TextEditingController jobController = TextEditingController();
  TextEditingController personSignController = TextEditingController();

  var logo = "".obs;
  var gender = 0.obs; // 0: 保密 1: 女  2: 男,
  var cityName = "".obs;
  var cityCode = "".obs;
  RxList<String> userTags = <String>[].obs;
  List<Tuple4<String, String, String, String>> provincesCity =
      <Tuple4<String, String, String, String>>[].obs;

  @override
  void onReady() {
    super.onReady();
    initData();
    getProvincesCityData();
  }

  initData() {
    logo.value = userService.user.logo ?? "";
    nicknameController.text = userService.user.nickName ?? "";
    gender.value = userService.user.gender ?? 0;
    ageController.text = userService.user.age.toString();
    jobController.text = userService.user.job ?? "";
    userTags.value = userService.user.userTags ?? [];
    cityName.value = userService.user.cityName ?? "";
    personSignController.text = userService.user.personSign ?? "";
  }

  getProvincesCityData() {
    Api.getProvincesCityData().then((response) {
      if (response != null) {
        response.listRegion?.forEach((response) {
          provincesCity.add(Tuple4(
            response.parentCode ?? "",
            response.parentName ?? "",
            response.code ?? "",
            response.name ?? "",
          ));
        });
      }
    });
  }

  uploadAvatar() async {
    if (!kIsWeb) {
      if (await Permission.photos.isDenied) {
        await Permission.photos.request();
      }
    }
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: kIsWeb ? FileType.custom : FileType.image,
      allowMultiple: false,
    );
    if (result == null || result.files.isEmpty) return;
    List<PlatformFile> files = result.files;
    PlatformFile file = files.first;
    Uint8List? originBytes = file.bytes;
    if (originBytes == null) return;
    final suffix = file.extension;
    UploadModel model = UploadModel(
      type: UploadType.image,
      path: "",
      name: file.name,
      status: UploadStatus.queuing,
      progress: 0,
      originBytes: originBytes,
      thumbnailImage: originBytes,
      fileSuffix: suffix ?? '',
    );
    LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          final result = await UploadUtils.uploadImage(model, (progress) {});
          if (result != null) {
            logo.value = result.path;
          }
        });
  }

  updateUserInfo() {
    final nickname = nicknameController.text;
    final age = int.tryParse(ageController.text) ?? 0;
    final job = jobController.text;
    final personSign = personSignController.text;
    Map<String, dynamic> parameter = {};
    if (logo.isNotEmpty) {
      parameter['logo'] = logo.value;
    }
    if (nickname.isNotEmpty) {
      parameter['nickName'] = nickname;
    }
    parameter['gender'] = gender.value;
    if (age > 0) {
      parameter['age'] = age;
    }
    if (job.isNotEmpty) {
      parameter['job'] = job;
    }
    if (userTags.isNotEmpty) {
      parameter['userTags'] = userTags;
    }
    if (cityName.value.isNotEmpty && cityCode.value.isNotEmpty) {
      parameter['code'] = cityCode.value;
    }
    if (personSign.isNotEmpty) {
      parameter['personSign'] = personSign;
    }
    if ((VipUtils.isVip(userService.user.vipType ?? 0,
            expiredVip: userService.user.expiredVip ?? "")) ||
        userService.isBlogger) {
      Api.updateUserInfo(parameter).then((response) {
        if (response) {
          showToast("修改成功");
          userService.updateAPIUserInfo();
          Get.back();
        }
      });
    }
  }
}
