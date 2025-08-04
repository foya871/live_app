part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiAi on _Api {
  ///获取换脸模版
  ///[type] 2:图片换脸；3:视频换脸
  ///[sortNum] 1-最多使用。2-最新上传
  Future<List<AiStencilModel>> fetchAiFaceStencil({
    required int type,
    required int sortNum,
    required int page,
    int pageSize = 20,
  }) async {
    try {
      final response = await httpInstance.get(
        url: 'aibox/getAllStencil',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'type': type,
          'sortNum': sortNum,
        },
        complete: AiStencilModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  // 维护
  Future<AiEntranceConfigModel?> fetchAiEntranceConfig() async {
    try {
      final resp = await httpInstance.get(
        url: 'aibox/entranceConfig',
        complete: AiEntranceConfigModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  // 去衣-下单
  Future<BaseRespModel> createAiClothOffBoxOrder(Uint8List file) =>
      createAiBoxOrder(type: 1, file: file, stencilId: null);

  // 图片换脸
  Future<BaseRespModel> createAiFaceImageOrder(
          String stencilId, Uint8List file) =>
      createAiBoxOrder(type: 2, file: file, stencilId: stencilId);

  // 视频换脸
  Future<BaseRespModel> createAiFaceVideoOrder(
          String stencilId, Uint8List file) =>
      createAiBoxOrder(type: 3, file: file, stencilId: stencilId);

  Future<BaseRespModel> createAiBoxOrder(
      {required int type,
      required Uint8List file,
      required String? stencilId}) {
    Map<String, dynamic> body = {'type': type};
    if (stencilId != null && stencilId.isNotEmpty) {
      body['stencilId'] = stencilId;
    }
    return ApiCode.warp(
      httpInstance.multiPartFormPost(
        url: 'aibox/createAiBoxOrder',
        file: file,
        body: body,
      ),
    );
  }

  // 自定义换脸-步骤1
  Future<String?> createAiFaceCustomStencil(Uint8List file) async {
    try {
      final resp = await httpInstance.multiPartFormPost(
        url: 'aibox/new/customizeStencil',
        file: file,
      );
      if (resp is Map) {
        final orderNo = resp['orderNo'];
        if (orderNo is String && orderNo.isNotEmpty) {
          return orderNo;
        }
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  // 自定义换脸-步骤2
  Future<BaseRespModel> createAiFaceCustomOrder({
    required Uint8List file,
    required String orderNo,
  }) =>
      _createAiBoxOrderNew(file: file, orderNo: orderNo, type: 4);

  Future<BaseRespModel> _createAiBoxOrderNew({
    required Uint8List file,
    required String orderNo,
    required int type,
  }) {
    return ApiCode.warp(
      httpInstance.multiPartFormPost(
        url: 'aibox/new/createAiBoxOrder',
        file: file,
        body: {'type': type, 'orderNo': orderNo},
      ),
    );
  }

  ///视频去衣  GIF视频
  ///步骤一
  Future<Tuple2<String, String>> createAiVideoClothOrder(
      {required String fileName}) async {
    try {
      final resp = await httpInstance.get(
        url: 'ai/get/oss/signUrl',
        queryMap: {'objectName': fileName},
      );
      if (resp != null) {
        return Tuple2(resp['filePath'], resp['signUrl']);
      }
      return const Tuple2('', '');
    } catch (e) {
      logger.e(e);
      return const Tuple2('', '');
    }
  }

  ///视频去衣  GIF视频
  ///步骤二 上传文件到阿里云
  ///
  Future<bool> createAiVideoClothOrder2({
    required String signUrl,
    required File file,
  }) async {
    HttpClient client = HttpClient();
    try {
      Uri uri = Uri.parse(signUrl);
      HttpClientRequest request = await client.putUrl(uri);
      await request.addStream(file.openRead());
      HttpClientResponse response = await request.close();
      if (response.statusCode == 200) {
        logger.d("上传完成，状态码: ${response.statusCode}");
        return true;
      } else {
        logger.d("上传失败: ${response.statusCode}");
        return false;
      }
    } catch (e) {
      logger.e("上传失败: $e");
      return false;
    } finally {
      client.close();
    }
  }

  ///视频去衣  GIF视频
  ///步骤三
  ///[sourcePath] 上传的文件路径
  ///[type] VIDEO_CLOTHES-视频去衣 IMG_TO_VIDEO-GIF视频
  Future<bool> createAiVideoClothOrder3({
    required String sourcePath,
    required int fileType,
  }) async {
    String type = '';
    if (fileType == 5) {
      type = 'VIDEO_CLOTHES';
    } else {
      type = 'IMG_TO_VIDEO';
    }
    try {
      await httpInstance.post(
        url: 'ai/create/order',
        body: {'sourcePath': sourcePath, 'type': type},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  // 换脸，获取图片和视频的分类
  Future<List<AiStencilClassModel>?> fetchAiFaceVideoClassify() =>
      _fetchAiFaceClassify();

  Future<List<AiStencilClassModel>?> fetchAiFaceImageClassify() =>
      _fetchAiFaceClassify();

  Future<List<AiStencilClassModel>?> _fetchAiFaceClassify() async {
    try {
      final resp = await httpInstance.get(
        url: 'aibox/getClassify',
        queryMap: {
          'page': Consts.pageFirst,
          'pageSize': 100, //一次获取完
        },
        complete: AiStencilClassModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<AiStencilModel>?> fetchAiFaceImageStencil({
    required int page,
    required int pageSize,
  }) =>
      _fetchAiFaceStencil(
        page: page,
        pageSize: pageSize,
        type: 2,
      );

  Future<List<AiStencilModel>?> fetchAiFaceVideoStencil({
    required int page,
    required int pageSize,
  }) =>
      _fetchAiFaceStencil(
        page: page,
        pageSize: pageSize,
        type: 3,
      );

  Future<List<AiStencilModel>?> _fetchAiFaceStencil({
    required int page,
    required int pageSize,
    required int type, //2:图片换脸；3:视频换脸
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'aibox/getAllStencil',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'type': type,
        },
        complete: AiStencilModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  /// 获取图片去衣订单记录
  /// [type] 订单类型 5-视频去衣 6-GIF视频
  /// [status] 订单状态
  ///
  Future<List<AiRcRecordV2Model>> fetchAiClothRecord({
    required int type,
    required String status,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'aibox/getAiRcRecord',
        queryMap: {
          'type': type,
          'status': status,
          'page': page,
          'pageSize': pageSize
        },
        complete: AiRcRecordV2Model.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  /// 获取图片去衣订单记录
  /// [type] 订单类型 1-图片去衣
  /// [status] 订单状态
  ///
  Future<List<AiRcRecordV2Model>> fetchAiClothRecordV2({
    required int type,
    required String status,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'aibox/getAiRcRecordV2',
        queryMap: {
          'type': type,
          'status': status,
          'page': page,
          'pageSize': pageSize
        },
        complete: AiRcRecordV2Model.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  /// 获取视频换脸记录
  Future<List<AiRcRecordV2Model>> fetchAiFaceRecord({
    required int type,
    required AiRecordStatus status,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'aibox/getAiRecord',
        queryMap: {
          'type': type,
          'status': status,
          'page': page,
          'pageSize': pageSize
        },
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  ///删除单个记录
  Future<bool> delOneAiRecord(String tradeNo) async {
    try {
      await httpInstance.post(
        url: 'aibox/delOneAiRecord',
        body: {'tradeNo': tradeNo},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  /// 删除记录
  Future<bool> delAiRecord(
      {required int type, required AiRecordStatus status}) async {
    try {
      await httpInstance.post(
        url: 'aibox/delAiRecord',
        body: {'status': status, 'type': type},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  ///申诉
  Future<bool> appealAiRecord({required String tradeNo}) async {
    try {
      await httpInstance.post(
        url: 'aibox/appealAiRecord',
        body: {'tradeNo': tradeNo},
      );
      return true;
    } catch (e) {
      return false;
    }
  }
}
