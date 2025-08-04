import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../http/api/api.dart';
import '../../../model/planet/emoji_model.dart';
import 'emote_group_state.dart';

class EmoteGroupLogic extends GetxController {
  final EmoteGroupState state = EmoteGroupState();

  var pageController = PagingController<int, EmojiModel>(firstPageKey: 1);

  int page = 1;
  bool request = false;
  void getEmojiList(bool refresh) {
    if (request) return;
    request = true;
    if (refresh) {
      page = 1;
      pageController.refresh();
    }
    Api.getEmojiList(page, 10).then((result) {
      page++;
      if (refresh) {
        pageController.appendPage(result ?? [], page);
      } else {
        pageController.appendLastPage(result ?? []);
      }
      request = false;
    }, onError: (e) {
      request = false;
    });
  }
}
