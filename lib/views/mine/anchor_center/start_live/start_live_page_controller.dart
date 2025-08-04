import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:live_app/components/diolog/dialog.dart';
import 'package:live_app/components/diolog/loading/loading_view.dart';
import 'package:live_app/http/api/api.dart';
import 'package:live_app/model/anchor/anchor_info_model.dart';
import 'package:live_app/model/anchor/sex_type_model.dart';
import 'package:live_app/utils/logger.dart';

class StartLivePageController extends GetxController {
  Rx<AnchorInfoModel> anchorInfo = AnchorInfoModel().obs;
  TextEditingController titleController = TextEditingController();
  TextEditingController ageController = TextEditingController();
  TextEditingController jobController = TextEditingController();
  TextEditingController priceController = TextEditingController();

  ///情趣类型
  RxList<SexTypeModel> interestList = <SexTypeModel>[].obs;

  ///=================以下为开播设置=================
  String coverImg = ''; //封面图
  String title = ''; //直播标题
  var isShowFaceIndex = 2.obs; //是否露脸
  RxList<String> interestChecked = <String>[].obs; //情趣类型
  var sex = 1.obs; //性别
  String age = ""; //年龄
  String job = ""; //职业
  var chargeType = 1.obs; //收费类型
  String unitPrice = ''; //单价

  @override
  void onInit() {
    getAnchorInfo();
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
    getInterests();
  }

  ///获取主播信息
  getAnchorInfo() {
    anchorInfo.value = Get.arguments;
    titleController.text = anchorInfo.value.title ?? '';
    isShowFaceIndex.value = anchorInfo.value.showFace == true ? 1 : 2;
    interestChecked.assignAll(anchorInfo.value.interestType ?? []);
    sex.value = anchorInfo.value.gender ?? 1;
    ageController.text = anchorInfo.value.age ?? '';
    jobController.text = anchorInfo.value.job ?? '';
    chargeType.value = anchorInfo.value.payType ?? 1;
    priceController.text = anchorInfo.value.unitPrice?.toString() ?? '';
  }

  ///获取情感类型
  getInterests() {
    Api.fetchSexType().then((response) {
      interestList.assignAll(response);
    });
  }

  checkSetting() {
    if (coverImg.isEmpty) {
      showToast('请上传封面图');
      return;
    }
    title = titleController.text.trim();
    if (title.isEmpty) {
      showToast('请输入直播标题');
      return;
    }
    age = ageController.text.trim();
    if (age.isEmpty) {
      showToast('请输入年龄');
      return;
    }
    job = jobController.text.trim();
    if (job.isEmpty) {
      showToast('请输入职业');
      return;
    }
    unitPrice = priceController.text.trim();
    if (unitPrice.isEmpty) {
      showToast('请输入单价');
      return;
    }
    if (double.parse(unitPrice) > 30) {
      showToast('请输入30金币以下的单价');
      return;
    }
    if (interestChecked.isEmpty) {
      showToast('请选择情趣类型');
      return;
    }
    submitLiveSetting();
  }

  ///提交开播设置
  submitLiveSetting() {
    LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          Api.startBroadcastSet(
            coverImg: coverImg,
            title: title,
            showFace: isShowFaceIndex.value == 1,
            interestType: interestChecked,
            gender: sex.value,
            age: age,
            job: job,
            payType: chargeType.value,
            unitPrice: int.parse(unitPrice),
          ).then((response) {
            if (response) {
              showToast('设置成功');
              Get.back();
            }
          });
        });
  }
}
