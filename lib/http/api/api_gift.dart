part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiGift on _Api {
  // 获取全部礼物
  Future<List<GiftModel>?> getAllGifts() async {
    try {
      final resp = await httpInstance.get(
        url: 'gift/getAllGifts',
        complete: GiftModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  // 获取背包礼物列表
  Future<List<UserBagModel>?> getUserGifts() async {
    try {
      final resp = await httpInstance.get(
        url: 'gift/getUserGifts',
        complete: UserBagModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      logger.d('getUserGifts error $e');
      return null;
    }
  }

  // 赠送礼物(背包)
  Future<BaseRespModel> giveGiftFromBag(
          {required String bagId, required int toUserId}) =>
      ApiCode.warp(
        httpInstance.post(
          url: 'gift/bag/give',
          body: {
            'id': bagId,
            'toUserId': toUserId,
          },
          // apiCodeToastChecker: (apiCode) => apiCode != ApiCode.goldLack,
        ),
      );

  // 赠送礼物(金币)
  Future<BaseRespModel> giveGiftByGold(
          {required String giftId, required int toUserId}) =>
      ApiCode.warp(
        httpInstance.post(
          url: 'gift/pur/give',
          body: {
            'giftId': giftId,
            'toUserId': toUserId,
          },
          // apiCodeToastChecker: (apiCode) => apiCode != ApiCode.goldLack,
        ),
      );
}
