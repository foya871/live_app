import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:live_app/http/api/api.dart';
import 'package:live_app/model/anchor/income_stat_model.dart';
import 'package:live_app/model/mine/record_model.dart';
import 'package:live_app/model/mine/withdraw_record_model.dart';

class IncomeRecordPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  Rx<IncomeStatModel> incomeStat = IncomeStatModel().obs;
  final PagingController<int, RecordModel> pagingControllersIncome =
      PagingController(firstPageKey: 1);
  final PagingController<int, WithdrawRecordModel> pagingControllersWithdraw =
      PagingController(firstPageKey: 1);
  int pageIndexIncome = 1;
  int pageIndexWithdraw = 1;
  late TabController tabController;
  List<Tab> tabs = const [
    Tab(text: '收益明细'),
    Tab(text: '提现记录'),
  ];

  get pagingControllers => null;

  @override
  void onInit() {
    tabController = TabController(length: tabs.length, vsync: this);
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
    getIncomeStatistics();
    getIncomeData(isRefresh: true);
    getWithdrawData(isRefresh: true);
  }

  ///获取收益统计
  getIncomeStatistics() {
    Api.fetchIncomeStatistics().then((response) {
      if (response != null) {
        incomeStat.value = response;
      }
    });
  }

  ///获取收益记录
  getIncomeData({required bool isRefresh}) async {
    if (isRefresh) {
      pageIndexIncome = 1;
      pagingControllersIncome.refresh();
    }
    Api.geUserflowRecordList(page: pageIndexIncome).then((response) {
      if (response.isNotEmpty) {
        pagingControllersIncome.appendPage(response, pageIndexIncome);
        pageIndexIncome++;
      } else {
        pagingControllersIncome.appendLastPage([]);
      }
    });
  }

  ///获取提现记录
  getWithdrawData({required bool isRefresh}) async {
    if (isRefresh) {
      pageIndexWithdraw = 1;
      pagingControllersWithdraw.refresh();
    }
    Api.geUserWithDrawRecordList(page: pageIndexWithdraw).then((response) {
      if (response.isNotEmpty) {
        pagingControllersWithdraw.appendPage(response, pageIndexWithdraw);
        pageIndexWithdraw++;
      } else {
        pagingControllersWithdraw.appendLastPage([]);
      }
    });
  }
}
