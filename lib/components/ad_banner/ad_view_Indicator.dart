import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:live_app/assets/app_color.dart';
import 'package:live_app/components/app_bg_view.dart';
import 'package:live_app/components/image_view.dart';
import 'package:live_app/model/advertisements/ad_resp_model.dart';
import 'package:live_app/utils/extension.dart';

import '../../utils/ad_jump.dart';

class AdViewIndicator extends StatefulWidget {
  final List<dynamic> items;
  final double? height;

  const AdViewIndicator({
    super.key,
    required this.items,
    this.height,
  });

  @override
  State<AdViewIndicator> createState() => _AdViewIndicatorState();
}

class _AdViewIndicatorState extends State<AdViewIndicator> {
  int currentIndex = 0;
  final CarouselSliderController carouselCtrl = CarouselSliderController();

  List<dynamic> get _items => widget.items;
  @override
  void initState() {
    super.initState();
  }

  String imgSrc(dynamic item) =>
      item is AdvertisementInfos ? item.adImage ?? '' : item;

  @override
  Widget build(BuildContext context) {
    if (_items.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 190.w,
          child: Stack(
            children: [
              CarouselSlider.builder(
                carouselController: carouselCtrl,
                itemCount: _items.length,
                itemBuilder: (context, index, pageViewIndex) {
                  return ImageView(
                    src: imgSrc(_items[currentIndex]),
                    width: double.infinity,
                    height: 190.w,
                    fit: BoxFit.fill,
                    borderRadius: BorderRadius.circular(4.w),
                  ).onOpaqueTap(() {
                    final item = _items[currentIndex];
                    if (item is AdvertisementInfos) {
                      kAdjump(item.adJump ?? '', item.adId ?? 0, 2);
                    }
                  });
                },
                options: CarouselOptions(
                  autoPlay: true,
                  enlargeCenterPage: true,
                  viewportFraction: 1,
                  aspectRatio: (332 / 190),
                  onPageChanged: (index, reason) {
                    setState(() {
                      currentIndex = index;
                    });
                  },
                ),
              ),
              if (_items[currentIndex] is AdvertisementInfos)
                Positioned(
                  left: 6.w,
                  bottom: 6.w,
                  child: AppBgView(
                    padding:
                        EdgeInsets.symmetric(horizontal: 5.w, vertical: 1.w),
                    backgroundColor: Colors.black38,
                    radius: 3.w,
                    textColor: Colors.white,
                    text: '广告',
                  ),
                ),
            ],
          ),
        ),
        20.verticalSpace,
        SizedBox(
          height: widget.height ?? 80.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            shrinkWrap: true,
            itemCount: _items.length,
            itemBuilder: (context, index) {
              final ad = _items[index];
              return _buildItemView(ad, index);
            },
            separatorBuilder: (context, index) => 5.horizontalSpace,
          ),
        ),
      ],
    );
  }

  _buildItemView(dynamic ad, int index) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        currentIndex = index;
        setState(() {
          carouselCtrl.animateToPage(index);
        });
      },
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12.w),
              border: Border.all(
                  width: 1.w,
                  color: currentIndex == index
                      ? AppColor.color_27d4d0
                      : AppColor.transparent),
            ),
            child: ImageView(
              src: imgSrc(ad),
              width: 60.w,
              height: 60.w,
              fit: BoxFit.fill,
              borderRadius: BorderRadius.circular(12.w),
            ),
          ),
          3.verticalSpace,
          if (ad is AdvertisementInfos)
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
