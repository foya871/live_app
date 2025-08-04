import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:live_app/components/diolog/loading/loading_view.dart';
import 'package:live_app/model/anchor/anchor_hot_rank_model.dart';

import '../../http/api/api.dart';

class RankViewController extends GetxController with StateMixin {
  List<String> types = ["土豪榜", '魅力榜', '人气榜'];
  RxInt index = 0.obs;
  PagingController<int, AnchorHotRankModel> pageController =
      PagingController<int, AnchorHotRankModel>(firstPageKey: 1);

  @override
  void onInit() {
    change(null, status: RxStatus.loading());
    _loadData();
    super.onInit();
  }

  void changeType(int type) {
    if (index.value != type) {
      index.value = type;
      update();
      _loadData();
    }
  }

  void _loadData() async {
    final ct = Get.context;
    if (ct == null) {
      _load();
    } else {
      LoadingView.singleton.wrap(
          context: ct,
          asyncFunction: () async {
            _load();
          });
    }
  }

  void _load() async {
    pageController.itemList?.clear();
    final result = await Api.fetchHotAnchors(type: index.value);
    change(null, status: RxStatus.success());
    pageController.appendPage(result, 1);
    update();
  }
}
