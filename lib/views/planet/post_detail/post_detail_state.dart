import 'package:get/get.dart';

import '../../../model/planet/dynamic_model.dart';

class PostDetailState {
  PostDetailState() {
    ///Initialize variables
  }

  late int dynamicId;
  ///详情
  var detail = DynamicModel().obs;

  // var payers = RxList.empty(growable: true);
}
