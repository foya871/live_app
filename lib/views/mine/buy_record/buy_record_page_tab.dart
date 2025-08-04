/*
 * @Author: david wumingshi555888@gmail.com
 * @Date: 2025-02-21 22:36:01
 * @LastEditors: david wumingshi555888@gmail.com
 * @LastEditTime: 2025-03-02 09:37:20
 * @FilePath: /live_app/lib/views/mine/mine_record/record_page_tab.dart
 * @Description: 
 * Copyright (c) 2025 by ${git_name} email: ${git_email}, All Rights Reserved.
 */
import 'package:live_app/components/tab_bar_indicator/easy_fixed_indicator.dart';

import 'package:live_app/utils/color.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:live_app/views/mine/buy_record/buy_mine_record_page.dart';

import '../vip_wallet/buy_record_page.dart';

class BuyRecordTabPage extends StatelessWidget {
  BuyRecordTabPage({super.key});
  final List tabs = [
    '粉丝团',
    '动态',
    '视频',
    // '写真',
    // '漫画',
    // '小说',
    // '游戏',
  ];

  Widget initList(String v) {
    return BuyMineRecordPage(
      title: v,
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: tabs.length,
      child: Scaffold(
        appBar: _buildAppBar(context),
        body: TabBarView(
          children: tabs.map((v) {
            return initList(v);
          }).toList(),
        ),
      ),
    );
  }

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      title: Text("购买资源",
          textAlign: TextAlign.center,
          style: TextStyle(
            color: COLOR.hexColor("#333333"),
            fontSize: 16.w,
            fontWeight: FontWeight.w600,
          )),
      bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: TabBar(
              tabAlignment: TabAlignment.start,
              isScrollable: true,
              labelStyle: TextStyle(
                color: Color(0xFF27d4d0),
                fontSize: 14.w,
              ),
              indicatorColor: Color(0xFF27d4d0),
              unselectedLabelStyle: TextStyle(
                color: Color(0xFF666665),
                fontSize: 14.w,
              ),
              dividerColor: Colors.transparent,
              indicatorPadding: EdgeInsets.only(bottom: 6.w),
              tabs: tabs.map((v) => Tab(text: v)).toList())),
    );
  }
}
