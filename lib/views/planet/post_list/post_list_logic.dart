import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../http/api/api.dart';
import '../../../model/planet/dynamic_model.dart';
import 'post_list_state.dart';

class PostListLogic extends GetxController {
  final PostListState state = PostListState();
  late var pageController = PagingController<int,DynamicModel>(firstPageKey: page);

  var page = 1;
  bool request = false;

  void loadData(bool refresh){
    if(request) return;
    request = true;
    if(refresh){
      page = 1;
      pageController.refresh();
    }
    Api.getCommunityDynamicList(3, 2, page, 10).then((result){
      page++;
      if(refresh){
        pageController.appendPage(result ?? [], page);
      } else {
        pageController.appendLastPage(result ?? []);
      }
      request = false;
    },onError: (e){
      request = false;
    });
  }




}
