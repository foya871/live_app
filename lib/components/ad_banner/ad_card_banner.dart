import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/assets/styles.dart';
import 'package:live_app/components/image_view.dart';
import 'package:live_app/model/advertisements/ad_resp_model.dart';
import 'package:live_app/utils/ad_jump.dart';
import 'package:live_app/utils/enum.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/utils/initAdvertisementInfo.dart';

class AdCardBanner extends StatefulWidget {
  const AdCardBanner({
    super.key,
    required this.address,
    this.height = 170,
  });

  final String address;
  final double? height;

  const AdCardBanner.index({
    super.key,
    this.height = 170,
  }) : address = AdPlaceNameEnum.INDEXBANNER;

  @override
  State createState() => _AdCardBannerState();
}

class _AdCardBannerState extends State<AdCardBanner> {
  late PageController pageController;
  int currentPage = 1;
  var imageUrls = <AdvertisementInfos>[];
  var originalImages = <AdvertisementInfos>[];

  @override
  void initState() {
    super.initState();
    originalImages = initSequenceAdvertisementInfo(widget.address);
    prepareImages();
    pageController = PageController(
      viewportFraction: 0.92,
      initialPage: currentPage,
    );
    startAutoSlide();
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  void prepareImages() {
    if (originalImages.length < 3) {
      imageUrls = [...originalImages]; // 长度小于3时直接使用原数据
    } else {
      imageUrls = [
        ...originalImages.sublist(originalImages.length - 3), // 取最后3个
        ...originalImages, // 原始数据
        ...originalImages.sublist(0, 3), // 取前3个
      ];
    }
  }

  void startAutoSlide() {
    Timer.periodic(const Duration(seconds: 3), (Timer timer) {
      currentPage++;
      if (pageController.hasClients) {
        pageController.animateToPage(
          currentPage,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  void onPageChanged(int index) {
    setState(() {
      currentPage = index;
    });

    if (index == 0) {
      Future.delayed(const Duration(milliseconds: 50), () {
        pageController.jumpToPage(imageUrls.length - 6);
      });
    }

    if (index == imageUrls.length - 3) {
      Future.delayed(const Duration(milliseconds: 50), () {
        pageController.jumpToPage(3);
      });
    }
  }

  Widget buildImageCard(AdvertisementInfos ad) {
    return ImageView(
      src: ad.adImage ?? '',
      fit: BoxFit.fill,
      height: widget.height?.w,
      borderRadius: Styles.borderRadius.xs,
    ).marginOnly(right: 6.w).onOpaqueTap(() {
      kAdjump(ad, ad.adId, 2);
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height?.w,
      child: PageView.builder(
          controller: pageController,
          itemCount: imageUrls.length,
          onPageChanged: onPageChanged,
          itemBuilder: (context, index) {
            int firstImageIndex = (index * 3) % imageUrls.length;
            int secondImageIndex = (firstImageIndex + 1) % imageUrls.length;
            int thirdImageIndex = (firstImageIndex + 2) % imageUrls.length;
            return Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Flexible(
                  flex: 1,
                  child: buildImageCard(imageUrls[firstImageIndex]),
                ),
                if (secondImageIndex < imageUrls.length) ...[
                  Flexible(
                    flex: 1,
                    child: buildImageCard(imageUrls[secondImageIndex]),
                  ),
                ],
                if (thirdImageIndex < imageUrls.length) ...[
                  Flexible(
                    flex: 1,
                    child: buildImageCard(imageUrls[thirdImageIndex]),
                  ),
                ],
              ],
            );
          }),
    );
  }
}
