import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../model/comment/comment_dynamic_model.dart';

class VideoDetailState {
  VideoDetailState() {
    ///Initialize variables
  }

  late int videoId;
  var tabs = ["简介", "评论"].obs;
  late TabController tabController;

  ///评论
  var refreshController = EasyRefreshController(controlFinishLoad: true, controlFinishRefresh: true);
  var comments = RxList<CommentDynamicModel>.empty(growable: true);
  Rx<CommentDynamicModel?> replyItem = Rx(null);
  ///输入框焦点
  var inputFocus = FocusNode();
  ///文本控制器
  var textEditingController = TextEditingController();



}
