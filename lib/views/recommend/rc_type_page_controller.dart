import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:live_app/components/diolog/dialog.dart';

import '../../http/api/api.dart';
import '../../model/anchor/anchor_info_model.dart';
import '../../model/anchor/sex_type_model.dart';

class RcTypePageController extends GetxController with StateMixin {
  RxList<SexTypeModel> types = <SexTypeModel>[].obs;
  RxInt index = 0.obs;

  void selectTypeItem(int idx) {
    if (index.value != idx) {
      index.value = idx;
      page = 1;
      pageController.appendPage([], 1);
      update();
    }
  }

  @override
  void onInit() {
    change(null, status: RxStatus.loading());
    final args = Get.arguments;
    if (args is List<SexTypeModel>) types.value = args;
    index.value = int.tryParse(Get.parameters["index"]!) ?? 0;
    change(null, status: RxStatus.success());
    pageController.addPageRequestListener((pageKey) {
      _loadData(page);
    });
    super.onInit();
  }

  int page = 1;
  PagingController<int, AnchorInfoModel> pageController =
      PagingController<int, AnchorInfoModel>(firstPageKey: 1);

  void _loadData(int pageKey) async {
    final result = await Api.fetchAnchorsBySexType(
      interestType: types.value[index.value].interestTitle ?? '',
      page: pageKey,
      pageSize: 3,
    );
    if (result != null && result.isNotEmpty == true) {
      pageController.itemList?.clear();
      pageController.appendLastPage(result);
      page++;
      update();
    } else {
      if (pageKey == 1) {
        pageController.appendLastPage([]);
      } else {
        ///
        showToast("没有更多了！");
      }
    }
  }
}
