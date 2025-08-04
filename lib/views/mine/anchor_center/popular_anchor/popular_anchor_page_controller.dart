import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:live_app/http/api/api.dart';
import 'package:live_app/model/anchor/anchor_hot_rank_model.dart';

class PopularAnchorPageController extends GetxController {
  EasyRefreshController refreshController = EasyRefreshController();
  final PagingController<int, AnchorHotRankModel> pagingController =
      PagingController(firstPageKey: 1);

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  getPopularAnchors({bool isRefresh = true}) {
    Api.fetchHotAnchors(type: 2,size: 100).then((value) {
      pagingController.appendLastPage(value);
    });
  }
}
