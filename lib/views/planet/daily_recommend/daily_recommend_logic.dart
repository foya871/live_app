import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:live_app/utils/utils.dart';

import '../../../http/api/api.dart';
import '../../../model/planet/daily_recommend_model.dart';
import 'daily_recommend_state.dart';

class DailyRecommendLogic extends GetxController {
  final DailyRecommendState state = DailyRecommendState();
  late var pageController = PagingController<int,DailyRecommendModel>(firstPageKey: page);


  var page = 1;
  bool request = false;

  void loadData(bool refresh){
    if(request) return;
    request = true;
    if(refresh){
      page = 1;
      pageController.refresh();
    }
    Api.getDailyRecommendList(page, 10).then((result){
      page++;
      if(refresh){
        pageController.appendPage(result ?? [], page);
      } else {
        if(notEmpty(pageController.itemList)){
          ///这里有可能因分页造成月份跟之前月份重复，所以需要合并
          var last = pageController.itemList!.last;
          if(last.monthStr == result?.first.monthStr && notEmpty(result)){
            last.dynamicList?.addAll(result?.first.dynamicList ?? []);
            result?.removeAt(0);
            pageController.appendLastPage(result ?? []);
          } else {
            pageController.appendLastPage(result ?? []);
          }
        } else {
          pageController.appendLastPage(result ?? []);
        }
      }
      request = false;
    },onError: (e){
      request = false;
    });
  }




}
