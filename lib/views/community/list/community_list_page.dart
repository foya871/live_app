import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/src/extensions/widget_extensions.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:live_app/assets/styles.dart';
import 'package:live_app/components/circle_image.dart';
import 'package:live_app/components/image_view.dart';
import 'package:live_app/components/keep_alive_wrapper.dart';
import 'package:live_app/components/no_more/no_data.dart';
import 'package:live_app/components/no_more/no_more.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/http/api/api.dart';
import 'package:live_app/model/community/community_model.dart';
import 'package:live_app/utils/ad_jump.dart';
import 'package:live_app/utils/color.dart';
import 'package:live_app/utils/enum.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/utils/initAdvertisementInfo.dart';
import 'package:live_app/views/community/list/community_cell.dart';
import 'package:tuple/tuple.dart';

class CommunityListPage extends StatefulWidget {
  const CommunityListPage({
    super.key,
    required this.dataType,
  });

  final int dataType;

  @override
  State createState() => _CommunityListPageState();
}

class _CommunityListPageState extends State<CommunityListPage> {
  final _pageSize = 40;
  final PagingController<int, CommunityModel> _pagingController =
      PagingController(firstPageKey: 1);
  var mp4Domain = '';

  var ad = initWeightAdvertisementInfo(AdPlaceNameEnum.PLAY_PAGE);
  final intervalNum = initRuleIntervalNum(AdPlaceNameEnum.PLAY_PAGE);

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
    super.initState();
  }

  Future _initListData(int pageKey) async {
    List<CommunityModel>? result = [];
    Tuple3<String, String, List<CommunityModel>?>? tuple;
    if (widget.dataType == 1 || widget.dataType == 2) {
      tuple = await Api.getDynamicList(
        sortType: widget.dataType,
        page: pageKey,
        pageSize: _pageSize,
      );
    } else if (widget.dataType == 3) {
      tuple = await Api.getAttentionDynamicList(
        page: pageKey,
        pageSize: _pageSize,
      );
    }

    if (tuple != null) {
      if (tuple.item2.isNotEmpty) {
        mp4Domain = tuple.item2;
      }
      result = tuple.item3;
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
        child: PagedListView<int, CommunityModel>(
          padding: EdgeInsets.only(top: 0.w),
          addAutomaticKeepAlives: true,
          pagingController: _pagingController,
          builderDelegate: PagedChildBuilderDelegate<CommunityModel>(
            noMoreItemsIndicatorBuilder: (context) => const NoMore(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            itemBuilder: (context, item, index) {
              if ((widget.dataType == 1 || widget.dataType == 2) &&
                  index > 0 &&
                  intervalNum > 0 &&
                  (index + 1) % intervalNum == 0 &&
                  ad != null &&
                  ad?.adId != null) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommunityCell(
                      model: item,
                      mp4Domain: mp4Domain,
                    ),
                    Column(
                      children: <Widget>[
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: <Widget>[
                            Row(
                              children: <Widget>[
                                CircleImage.network(
                                  ad?.adImage ?? '',
                                  size: 40.w,
                                ),
                                Text(
                                  '广告君',
                                  style: TextStyle(
                                    color: COLOR.black,
                                    fontSize: 12.w,
                                  ),
                                ).marginOnly(left: 6.w),
                              ],
                            ),
                            Image.asset(
                              AppImagePath.community_ad,
                              width: 62.w,
                              height: 22.w,
                            ),
                          ],
                        ),
                        ImageView(
                          src: ad?.adImage ?? '',
                          width: double.infinity,
                          height: 190.w,
                          borderRadius: Styles.borderRadius.m,
                        ).marginOnly(top: 12.w),
                        Divider(
                          color: COLOR.color_EFEFEF,
                          thickness: 1.w,
                          height: 0.w,
                        ).marginOnly(top: 20.w, bottom: 20.w),
                      ],
                    ).marginOnly(left: 12.w, right: 12.w).onOpaqueTap(() {
                      kAdjump(ad, ad?.adId);
                    }),
                  ],
                );
              }
              return CommunityCell(
                model: item,
                mp4Domain: mp4Domain,
              );
            },
          ),
        ),
      ),
    );
  }
}
