import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:live_app/services/storage_service.dart';
import 'package:live_app/utils/logger.dart';

class SearchHistoryState {
  final storageService = Get.find<StorageService>();

  /// 搜索历史
  RxList<String> searchHistory = <String>[].obs;

  /// 获取搜索历史
  getSearchHistory() {
    searchHistory.value = storageService.history;
    searchHistory.refresh();
  }

  ///添加搜索历史
  addSearchHistory(String searchContent) {
    if (!searchHistory.contains(searchContent)) {
      searchHistory.insert(0, searchContent);
    }
    storageService.setHistory(searchContent);
    searchHistory.refresh();
  }

  ///清空搜索历史
  clearSearchHistory() {
    searchHistory.clear();
    storageService.deleteHistory();
  }
}
