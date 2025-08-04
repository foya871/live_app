import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:live_app/components/image_view.dart';
import 'package:live_app/model/advertisements/ad_resp_model.dart';
import 'package:live_app/utils/initAdvertisementInfo.dart';

import '../../utils/ad_jump.dart';

class AdViewListHorizontal extends StatefulWidget {
  final String address;
  final double? height;

  const AdViewListHorizontal({
    super.key,
    required this.address,
    this.height,
  });

  @override
  State<AdViewListHorizontal> createState() => _AdViewListHorizontalState();
}

class _AdViewListHorizontalState extends State<AdViewListHorizontal> {
  var ads = <AdvertisementInfos>[];

  @override
  void initState() {
    ads = initSequenceAdvertisementInfo(widget.address);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height ?? 80.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        shrinkWrap: true,
        itemCount: ads.length,
        itemBuilder: (context, index) {
          final ad = ads[index];
          return _buildItemView(ad);
        },
        separatorBuilder: (context, index) => 5.horizontalSpace,
      ),
    );
  }

  _buildItemView(AdvertisementInfos ad) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        kAdjump(ad, ad.adId, 2);
      },
      child: Column(
        children: [
          ImageView(
            src: ad.adImage ?? '',
            width: 60.w,
            height: 60.w,
            borderRadius: BorderRadius.circular(12.w),
          ),
          3.verticalSpace,
          Text(
            ad.adName ?? '',
            style: TextStyle(
              fontSize: 14.sp,
              color: const Color(0xFF333333),
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
