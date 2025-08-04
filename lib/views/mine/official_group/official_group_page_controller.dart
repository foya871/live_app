import 'package:get/get.dart';
import 'package:live_app/http/api/api.dart';
import 'package:live_app/model/mine/official_group_model.dart';

class OfficialGroupPageController extends GetxController {
  ///交流群 官方合作
  RxList<OfficialGroupModel> officialGroup = <OfficialGroupModel>[].obs;

  @override
  void onInit() {
    getOfficialGroup();
    super.onInit();
  }

  getOfficialGroup() {
    Api.getOfficialGroup(type: 1).then((response) {
      if (response.isNotEmpty) {
        officialGroup.clear();
        officialGroup.addAll(response.where((e) => e.groupType == 1).toList());
      }
    });
  }
}
