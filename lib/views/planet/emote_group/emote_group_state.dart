import 'package:get/get.dart';

import '../../../model/planet/emoji_model.dart';

class EmoteGroupState {
  EmoteGroupState() {
    ///Initialize variables
  }

  ///热门表情包
  var hotEmotions = RxList<EmojiModel>.empty(growable: true);


}
