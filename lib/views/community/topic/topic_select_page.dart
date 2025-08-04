import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:live_app/components/circle_image.dart';
import 'package:live_app/components/easy_toast.dart';
import 'package:live_app/components/keep_alive_wrapper.dart';
import 'package:live_app/components/no_more/no_data.dart';
import 'package:live_app/components/no_more/no_more.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/http/api/api.dart';
import 'package:live_app/model/community/community_topic_model.dart';
import 'package:live_app/utils/color.dart';
import 'package:live_app/utils/extension.dart';

class TopicSelectPage extends StatefulWidget {
  const TopicSelectPage({super.key, required this.success});

  final Function success;

  @override
  State createState() => _TopicSelectPageState();
}

class _TopicSelectPageState extends State<TopicSelectPage> {
  final _pageSize = 100;
  final PagingController<int, CommunityTopicModel> _pagingController =
      PagingController(firstPageKey: 1);
  var topics = <CommunityTopicModel>[];
  var createTopics = <CommunityTopicModel>[];
  var topicTxt = '';
  var topicNum = 0;
  FocusNode topicFocusNode = FocusNode();
  TextEditingController topicEditingController = TextEditingController();
  ValueNotifier<String> defaultText = ValueNotifier('自定义标签，最多 5 个字');

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
    super.initState();
  }

  @override
  void dispose() {
    topicFocusNode.dispose();
    topicEditingController.dispose();
    super.dispose();
  }

  Future _initListData(int pageKey) async {
    var result = await Api.getTopic();

    result ??= [];
    final isLastPage = result.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(result);
      setState(() {
        topics.clear();
        var list = <CommunityTopicModel>[];
        for (int i = 0; i < createTopics.length; i++) {
          if (createTopics[i].selected == true) {
            list.add(createTopics[i]);
          }
        }

        topicNum = topics.length + list.length;
      });
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(result, nextPageKey as int?);
    }
  }

  AppBar _buildAppBar() {
    return AppBar(
      shadowColor: const Color.fromRGBO(0, 0, 0, 0),
      iconTheme: const IconThemeData(color: COLOR.black),
      backgroundColor: COLOR.transparent,
      title: Text(
        '选择话题（$topicNum/3）',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: COLOR.color_282828,
          fontSize: 16.w,
          fontWeight: FontWeight.w500,
        ),
      ),
      centerTitle: true,
      actions: [
        Image.asset(
          AppImagePath.community_submit,
          width: 50.w,
          height: 22.w,
        ).marginOnly(right: 12.w).onOpaqueTap(() {
          var list = <CommunityTopicModel>[];
          for (int i = 0; i < createTopics.length; i++) {
            if (createTopics[i].selected == true) {
              list.add(createTopics[i]);
            }
          }

          for (int i = 0; i < topics.length; i++) {
            if (topics[i].selected == true) {
              list.add(topics[i]);
            }
          }
          widget.success(List<CommunityTopicModel>.from(list));
          Get.back();
        }),
      ],
    );
  }

  _buildHead() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Container(
          width: double.infinity,
          height: 40.w,
          alignment: Alignment.centerLeft,
          decoration: BoxDecoration(
            color: COLOR.color_f3f3f3,
            borderRadius: BorderRadius.circular(8.w),
          ),
          child: Text(
            '#请输入自定义话题',
            textAlign: TextAlign.left,
            style: TextStyle(
              color: COLOR.color_919192,
              fontSize: 14.w,
              fontWeight: FontWeight.w500,
            ),
          ).marginOnly(left: 14.w),
        ).marginOnly(left: 12.w, top: 10.w, right: 12.w).onOpaqueTap(() {
          createTopicDialog();
        }),
        Wrap(
          spacing: 20.w,
          runSpacing: 0.w,
          children: createTopics.map((e) {
            return Padding(
              padding: EdgeInsets.only(top: 12.w, bottom: 12.w),
              child: Text(
                '#${e.name}',
                style: TextStyle(
                  color: e.selected == true
                      ? COLOR.color_27d4d0
                      : COLOR.color_8e8e8e,
                  fontSize: 12.w,
                  fontWeight: FontWeight.w500,
                ),
              ).onOpaqueTap(() {
                _notifyChanged(e.name ?? '');
              }),
            );
          }).toList(),
        ).marginOnly(left: 12.w),
      ],
    ).marginOnly(bottom: 12.w).sliver;
  }

  _notifyItemChanged(int position) {
    setState(() {
      bool selected = _pagingController.itemList?[position].selected ?? false;
      CommunityTopicModel? topic = _pagingController.itemList?[position];
      if (selected) {
        topics.remove(topic);
      } else {
        if (topicNum >= 3) {
          EasyToast.show('最多选择3个话题');
          return;
        }
      }
      _pagingController.itemList?[position].selected = !selected;
      if (_pagingController.itemList?[position].selected == true) {
        topics.add(topic!);
      }

      var list = <CommunityTopicModel>[];
      for (int i = 0; i < createTopics.length; i++) {
        if (createTopics[i].selected == true) {
          list.add(createTopics[i]);
        }
      }

      topicNum = topics.length + list.length;
    });
  }

  _addTopic(String text) {
    setState(() {
      if (topicNum >= 3) {
        EasyToast.show('最多输入3个话题');
        return;
      }

      createTopics.add(CommunityTopicModel.add(text, true));

      var list = <CommunityTopicModel>[];
      for (int i = 0; i < createTopics.length; i++) {
        if (createTopics[i].selected == true) {
          list.add(createTopics[i]);
        }
      }
      topicNum = topics.length + list.length;
    });
  }

  _notifyChanged(String text) {
    setState(() {
      bool selected = false;
      for (int i = 0; i < createTopics.length; i++) {
        if (createTopics[i].name == text) {
          selected = createTopics[i].selected!;
        }
      }

      if (!selected) {
        if (topicNum >= 3) {
          EasyToast.show('最多选择3个话题');
          return;
        }
      }

      for (int i = 0; i < createTopics.length; i++) {
        if (createTopics[i].name == text) {
          createTopics[i].selected = !createTopics[i].selected!;
        }
      }

      var list = <CommunityTopicModel>[];
      for (int i = 0; i < createTopics.length; i++) {
        if (createTopics[i].selected == true) {
          list.add(createTopics[i]);
        }
      }
      topicNum = topics.length + list.length;
    });
  }

  Future createTopicDialog() {
    return showDialog(
      context: Get.context!,
      barrierDismissible: true,
      builder: (context) {
        return Dialog(
          backgroundColor: COLOR.transparent,
          child: Container(
            width: 300.w,
            height: 233.w,
            decoration: BoxDecoration(
              color: COLOR.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              children: <Widget>[
                Text(
                  '创建标签',
                  style: TextStyle(
                    color: COLOR.black,
                    fontSize: 16.w,
                    fontWeight: FontWeight.w600,
                  ),
                ).marginOnly(top: 24.w),
                Container(
                  width: 268.w,
                  height: 40.w,
                  decoration: BoxDecoration(
                    color: COLOR.color_f3f3f3,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: TextField(
                      focusNode: topicFocusNode,
                      controller: topicEditingController,
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      maxLength: 5,
                      keyboardType: TextInputType.multiline,
                      style: TextStyle(
                        color: COLOR.black,
                        fontSize: 14.w,
                        fontWeight: FontWeight.w500,
                      ),
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.symmetric(
                            vertical: 11.w, horizontal: 0.w),
                        hintText: '自定义标签，最多 5 个字',
                        counterText: '',
                        hintStyle: TextStyle(
                          color: COLOR.color_919192,
                          fontSize: 14.w,
                          fontWeight: FontWeight.w500,
                        ),
                        border: InputBorder.none,
                      ),
                      onChanged: (text) {
                        if (text.isNotEmpty) {
                          topicTxt = text;
                        }
                      },
                    ),
                  ),
                ).marginOnly(left: 16.w, top: 20.w, right: 16.w),
                Container(
                  width: 240.w,
                  height: 38.w,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image:
                          AssetImage(AppImagePath.community_share_dialog_btn),
                      fit: BoxFit.fill,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      '确定',
                      style: TextStyle(
                        color: COLOR.white,
                        fontSize: 14.w,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ).marginOnly(top: 30.w).onOpaqueTap(() {
                  _addTopic(topicTxt);
                  topicEditingController.text = '';
                  Navigator.pop(context);
                }),
                Padding(
                  padding: EdgeInsets.all(15.w),
                  child: Text(
                    '取消',
                    style: TextStyle(
                      color: COLOR.color_919192,
                      fontSize: 14.w,
                    ),
                  ).onOpaqueTap(() {
                    Navigator.pop(context);
                  }),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: NestedScrollView(
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
          return <Widget>[
            _buildHead(),
          ];
        },
        body: KeepAliveWrapper(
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
                  return Container(
                    width: double.infinity,
                    height: 70.w,
                    decoration: BoxDecoration(
                      color: item.selected == true
                          ? COLOR.color_eafafb
                          : COLOR.color_f4f4f4,
                      borderRadius: BorderRadius.circular(8.w),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: <Widget>[
                            CircleImage.network(
                              item.logo ?? '',
                              size: 58.w,
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Row(
                                  children: <Widget>[
                                    Text(
                                      '#${item.name}#',
                                      style: TextStyle(
                                        color: COLOR.black,
                                        fontSize: 14.w,
                                      ),
                                    ),
                                  ],
                                ),
                                Text(
                                  '2.8w次浏览·2912 人参与',
                                  style: TextStyle(
                                    color: COLOR.color_b9b9b9,
                                    fontSize: 12.w,
                                  ),
                                ).marginOnly(top: 3.w),
                              ],
                            ).marginOnly(left: 15.w),
                          ],
                        ).marginOnly(left: 6.w),
                        if (item.selected == true)
                          Image.asset(
                            AppImagePath.community_selected,
                            width: 24.w,
                            height: 24.w,
                          ).marginOnly(right: 20.w),
                      ],
                    ),
                  )
                      .marginOnly(left: 12.w, right: 12.w, bottom: 12.w)
                      .onOpaqueTap(() {
                    _notifyItemChanged(index);
                  });
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
