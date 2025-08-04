part of 'api.dart';

extension ApiMall on _Api {
  ///获取商城分类
  Future<List<dynamic>> fetchMallClassify() async {
    try {
      final response = await httpInstance.get(
        url: 'mall/product/classify',
      );
      return response['classifies'] ?? [];
    } catch (e) {
      return [];
    }
  }

  ///获取商品列表
  Future<List<GoodsModel>> fetchGoodsList({
    required String classify,
    required String id,
  }) async {
    Map<String, String> queryMap = {};
    if (classify.isNotEmpty && classify != '全部') {
      queryMap['classify'] = classify;
    }
    if (id.isNotEmpty) {
      queryMap['id'] = id;
    }
    try {
      final response = await httpInstance.get(
        url: 'mall/product/list',
        queryMap: queryMap,
        complete: GoodsModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  ///购买商品
  Future<bool> buyGoods({
    required String address,
    required String productNum,
  }) async {
    try {
      await httpInstance.post(
        url: 'mall/product/purchase',
        body: {'address': address, 'productNum': productNum},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  ///购买记录
  Future<List<GoodsRecordModel>> fetchGoodsRecord({required String id}) async {
    try {
      Map<String, String> queryMap = {};
      if (id.isNotEmpty) {
        queryMap['id'] = id;
      }
      final response = await httpInstance.get(
        url: 'mall/purchase/record',
        queryMap: queryMap,
        complete: GoodsRecordModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }
}
