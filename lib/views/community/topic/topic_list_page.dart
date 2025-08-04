import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:live_app/components/keep_alive_wrapper.dart';
import 'package:live_app/components/no_more/no_data.dart';
import 'package:live_app/components/no_more/no_more.dart';
import 'package:live_app/http/api/api.dart';
import 'package:live_app/model/community/community_topic_model.dart';
import 'package:live_app/views/community/topic/topic_classify_cell.dart';

class TopicListPage extends StatefulWidget {
  const TopicListPage({
    super.key,
    required this.dataType,
  });

  final int dataType;

  @override
  State createState() => _TopicListPageState();
}

class _TopicListPageState extends State<TopicListPage> {
  final _pageSize = 40;
  final PagingController<int, CommunityTopicModel> _pagingController =
      PagingController(firstPageKey: 1);

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
    super.initState();
  }

  Future _initListData(int pageKey) async {
    List<CommunityTopicModel>? result = [];
    if (widget.dataType == 1) {
      result = await Api.getHotTopic();
    } else if (widget.dataType == 2) {
      result = await Api.getTopic();
    }

    result ??= [];
    final isLastPage = result.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(result);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(result, nextPageKey as int?);
    }
  }

  @override
  Widget build(BuildContext context) {
    return KeepAliveWrapper(
      child: RefreshIndicator(
        onRefresh: () => Future.sync(
          () => _pagingController.refresh(),
        ),
        child: PagedListView<int, CommunityTopicModel>(
          padding: EdgeInsets.only(top: 0.w),
          addAutomaticKeepAlives: true,
          pagingController: _pagingController,
          builderDelegate: PagedChildBuilderDelegate<CommunityTopicModel>(
            noMoreItemsIndicatorBuilder: (context) => const NoMore(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            itemBuilder: (context, item, index) {
              return TopicClassifyCell(
                model: item,
              );
            },
          ),
        ),
      ),
    );
  }
}
