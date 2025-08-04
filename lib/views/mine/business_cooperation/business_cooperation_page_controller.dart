import 'package:get/get.dart';
import 'package:live_app/http/api/api.dart';
import 'package:live_app/model/mine/official_group_model.dart';

class BusinessCooperationController extends GetxController {
  ///交流群 官方合作
  RxList<OfficialGroupModel> officialGroup = <OfficialGroupModel>[].obs;

  @override
  void onInit() {
    getOfficialGroup();
    super.onInit();
  }

  getOfficialGroup() {
    Api.getOfficialGroup().then((response) {
      if (response.isNotEmpty) {
        officialGroup.clear();
        officialGroup.addAll(response.where((e) => e.groupType == 2).toList());
      }
    });
  }
}
