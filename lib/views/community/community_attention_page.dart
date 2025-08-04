import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/components/ad_banner/ad_card_banner.dart';
import 'package:live_app/utils/enum.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/views/community/community_page_controller.dart';
import 'package:live_app/views/community/list/community_list_page.dart';

class CommunityAttentionPage extends GetView<CommunityPageController> {
  const CommunityAttentionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return NestedScrollView(
      headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
        return <Widget>[
          const AdCardBanner(address: AdPlaceNameEnum.INDEXBANNER).sliver,
        ];
      },
      body: const CommunityListPage(
        dataType: 3,
      ).marginOnly(top: 20.w),
    );
  }
}
