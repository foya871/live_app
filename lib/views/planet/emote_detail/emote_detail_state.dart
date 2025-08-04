import 'package:get/get.dart';
import 'package:live_app/model/planet/emoji_model.dart';

class EmoteDetailState {
  EmoteDetailState() {
    ///Initialize variables
  }

  late String emojiId;

  var title = ''.obs;

  var info = EmojiModel().obs;

}
