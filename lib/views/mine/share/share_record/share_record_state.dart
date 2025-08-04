import 'package:get/get.dart';

class ShareRecordState {
  ShareRecordState() {
    ///Initialize variables
  }

  var tabs = ["今日邀请记录","今日收益明细","历史邀请记录"];
  //累计邀请人数
  var totalInvite = 0.obs;
  //累计收益金额
  var totalProfit = 0.obs;

}
