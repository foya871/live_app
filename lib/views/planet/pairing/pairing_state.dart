import 'package:get/get.dart';

import '../../../components/planet/planet_filter_dialog.dart';
import '../../../model/planet/random_blogger_model.dart';

class PairingState {
  PairingState() {
    ///Initialize variables
  }

  // var isPairing = true.obs;

  ///筛选选项
  PlanetFilterResult? filter;
  ///匹配到的博主
  var blogger = RandoBloggerModel().obs;

}
