import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:live_app/views/planet/widget/emotion_cell.dart';

import '../../../assets/app_color.dart';
import '../../../components/image_view.dart';
import '../../../components/no_more/no_data.dart';
import '../../../generate/app_image_path.dart';
import '../../../model/planet/emoji_model.dart';
import '../../../routes/routes.dart';
import '../../../utils/widget_utils.dart';
import 'emote_group_logic.dart';
import 'emote_group_state.dart';

class EmoteGroupPage extends StatefulWidget {
  const EmoteGroupPage({Key? key}) : super(key: key);

  @override
  State<EmoteGroupPage> createState() => _EmoteGroupPageState();
}

class _EmoteGroupPageState extends State<EmoteGroupPage> {
  final EmoteGroupLogic logic = Get.put(EmoteGroupLogic());
  final EmoteGroupState state = Get.find<EmoteGroupLogic>().state;



  @override
  void dispose() {
    Get.delete<EmoteGroupLogic>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: WidgetUtils.buildAppBar("表情包"),
      body: Container(
        margin: EdgeInsets.symmetric(horizontal: 12.w),
        child: EasyRefresh(
          refreshOnStart: true,
          onRefresh: ()=> logic.getEmojiList(true),
          onLoad: ()=> logic.getEmojiList(false),
          child: PagedGridView<int,EmojiModel>(
            pagingController: logic.pageController,
            builderDelegate: PagedChildBuilderDelegate<EmojiModel>(
              firstPageProgressIndicatorBuilder: (context) =>
              const SizedBox.shrink(),
              newPageProgressIndicatorBuilder: (context) =>
              const SizedBox.shrink(),
              noMoreItemsIndicatorBuilder: (context) => const SizedBox.shrink(),
              noItemsFoundIndicatorBuilder: (context) => const NoData(),
              itemBuilder: (context, item, index) {
                return EmotionCell(item);
              },
            ),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisSpacing: 12.w,
              mainAxisSpacing: 12.w,
              childAspectRatio: 162/142,
              crossAxisCount: 2,
            ),
          ),
        ),
      ),
    );
  }

}
