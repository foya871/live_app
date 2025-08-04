import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../../http/api/api.dart';
import '../../../../model/mine/invite_profit_model.dart';
import '../../../../model/mine/spread_user_model.dart';
import 'share_record_state.dart';

class ShareRecordLogic extends GetxController with GetTickerProviderStateMixin{
  final ShareRecordState state = ShareRecordState();
  late TabController tabController;
  late var tiPageController = PagingController<int,SpreadUserModel>(firstPageKey: tiPage);
  late var tpPageController = PagingController<int,UserTrans>(firstPageKey: tpPage);
  late var hiPageController = PagingController<int,SpreadUserModel>(firstPageKey: hiPage);

  @override
  void onInit() {
    tabController = TabController(length: state.tabs.length, vsync: this);
    super.onInit();
  }

  var tiPage = 1;
  bool tiRequest = false;
  void loadTodayData(bool refresh){
    if(tiRequest) return;
    tiRequest = true;
    if(refresh){
      tiPage = 1;
      tiPageController.refresh();
    }
    Api.fecthSpreadUserList(page: tiPage, pageSize: 10).then((result){
      tiPage++;
      state.totalInvite.value = result?.allList?.length ?? 0;
      if(refresh){
        tiPageController.appendPage(result?.todayList ?? [], tiPage);
      } else {
        tiPageController.appendLastPage(result?.todayList ?? []);
      }
      tiRequest = false;
    },onError: (e){
      tiRequest = false;
    });
  }

  var hiPage = 1;
  bool hiRequest = false;
  void loadHistoryData(bool refresh){
    if(hiRequest) return;
    hiRequest = true;
    if(refresh){
      hiPage = 1;
      hiPageController.refresh();
    }
    Api.fecthSpreadUserList(page: hiPage, pageSize: 10).then((result){
      hiPage++;
      state.totalInvite.value = result?.allList?.length ?? 0;
      if(refresh){
        hiPageController.appendPage(result?.allList ?? [], hiPage);
      } else {
        hiPageController.appendLastPage(result?.allList ?? []);
      }
      hiRequest = false;
    },onError: (e){
      hiRequest = false;
    });
  }

  var tpPage = 1;
  bool tpRequest = false;
  void loadProfitData(bool refresh){
    if(tpRequest) return;
    tpRequest = true;
    if(refresh){
      tpPage = 1;
      tpPageController.refresh();
    }
    Api.fecthPromoteIncome(page: tpPage, pageSize: 10).then((result){
      tpPage++;
      state.totalProfit.value = result?.brokerage ?? 0;
      if(refresh){
        tpPageController.appendPage(result?.userTrans ?? [], tpPage);
      } else {
        tpPageController.appendLastPage(result?.userTrans ?? []);
      }
      tpRequest = false;
    },onError: (e){
      tpRequest = false;
    });
  }


}
