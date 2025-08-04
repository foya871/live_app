import 'package:json2dart_safe/json2dart.dart';
import 'package:live_app/components/pay/model/recharge_type_model.dart';
import 'package:live_app/model/play/cdn_model.dart';

import '../../utils/enum.dart';
import '../../utils/extension.dart';

class AiEntranceConfigModel {
  final String createdAt;
  final String id;
  final String img;
  final double rcPrice;
  final bool status;
  final String updatedAt;

  // 是否在维护
  bool get isMaintain => !status;

  AiEntranceConfigModel.empty() : this.fromJson({});

  AiEntranceConfigModel.fromJson(Map<String, dynamic> json)
      : createdAt = json.asString('createdAt'),
        id = json.asString('id'),
        img = json.asString('img'),
        rcPrice = json.asDouble('rcPrice'),
        status = json.asBool('status'),
        updatedAt = json.asString('updatedAt');

  static dynamic toBean(dynamic json) => AiEntranceConfigModel.fromJson(json);
}

class AiDrawPromptModel {
  final List<AiDrawPromptModel> childPrompt;
  final String coverImg;
  final int parentPromptId;
  final String promptEnglishTitle;
  final int promptId;
  final String promptTitle;
  final int promptType;
  final bool showVip;
  final AiDrawPromptShowType showShort;

  AiDrawPromptModel.empty() : this.fromJson({});

  AiDrawPromptModel.fromJson(Map<String, dynamic> json)
      : childPrompt =
            json.asList('childPrompt', AiDrawPromptModel.toBean) ?? [],
        coverImg = json.asString('coverImg'),
        parentPromptId = json.asInt('parentPromptId'),
        promptEnglishTitle = json.asString('promptEnglishTitle'),
        promptId = json.asInt('promptId'),
        promptTitle = json.asString('promptTitle'),
        promptType = json.asInt('promptType'),
        showVip = json.asBool('showVip'),
        showShort = json.asInt('showShort', AiDrawPromptShowTypeEnum.none);

  static dynamic toBean(dynamic json) => AiDrawPromptModel.fromJson(json);
}

class AiDrawDefaultPromptModel {
  final String id;
  final int defaultId;
  final String defaultName;
  final String coverImg;
  final List<AiDrawPromptModel> defaultPrompt;

  bool get isMangHe => defaultPrompt.isEmpty;

  AiDrawDefaultPromptModel.fromJson(Map<String, dynamic> json)
      : id = json.asString('id'),
        defaultId = json.asInt('defaultId'),
        defaultName = json.asString('defaultName'),
        coverImg = json.asString('coverImg'),
        defaultPrompt =
            json.asList('defaultPrompt', AiDrawPromptModel.toBean) ?? [];

  static dynamic toBean(dynamic json) =>
      AiDrawDefaultPromptModel.fromJson(json);
}

class AiVipCardModel {
  final int aiCardId;
  String aiCardName;
  final int aiVipNumber;
  final String desc;
  final double disPrice;
  final int expiredTime;
  final double price;
  final List<RechargeTypeModel> types;

  String get offPriceText => (price - disPrice).toStringAsShort();

  String get disPriceText => disPrice.toStringAsShort();

  AiVipCardModel.fromJson(Map<String, dynamic> json)
      : aiCardId = json.asInt('aiCardId'),
        aiCardName = json.asString('aiCardName'),
        aiVipNumber = json.asInt('aiVipNumber'),
        desc = json.asString('desc'),
        disPrice = json.asDouble('disPrice'),
        expiredTime = json.asInt('expiredTime'),
        price = json.asDouble('price'),
        types = json.asList('types', RechargeTypeModel.toBean) ?? [];

  static dynamic toBean(dynamic json) => AiVipCardModel.fromJson(json);
}

class AiVipProductModel {
  final List<AiVipCardModel> vipCardList;

  AiVipProductModel.empty() : this.fromJson({});

  AiVipProductModel.fromJson(Map<String, dynamic> json)
      : vipCardList = json.asList('vipCardList', AiVipCardModel.toBean) ?? [];

  static dynamic toBean(dynamic json) => AiVipProductModel.fromJson(json);
}

class AiStencilClassModel {
  final int classId;
  final String classTitle;

  AiStencilClassModel.empty() : this.fromJson({});

  AiStencilClassModel.fromJson(Map<String, dynamic> json)
      : classId = json.asInt('classId'),
        classTitle = json.asString('classTitle');

  static dynamic toBean(dynamic json) => AiStencilClassModel.fromJson(json);
}

class AiStencilModel {
  final double amount;
  final String createdAt;
  final String fileName;
  final String fileServerId;
  final String originalImg;
  final String playPath;
  final int playTime;
  final int status;
  final String stencilId;
  final String stencilName;
  final String type; // rpv, rpi
  final String updatedAt;
  final String authKey;
  final CdnRsp? cdnRes;
  final int? useNum;

  bool get isVideo => type == 'rpv';

  bool get isImage => type == 'rpi';

  String buildPlayUrl() => '';

  AiStencilModel.empty() : this.fromJson({});

  bool get isEmpty => stencilId == '';

  AiStencilModel.fromJson(Map<String, dynamic> json)
      : amount = json.asDouble('amount'),
        createdAt = json.asString('createdAt'),
        fileName = json.asString('fileName'),
        fileServerId = json.asString('fileServerId'),
        originalImg = json.asString('originalImg'),
        playPath = json.asString('playPath'),
        playTime = json.asInt('playTime'),
        useNum = json.asInt('useNum'),
        status = json.asInt('status'),
        stencilId = json.asString('stencilId'),
        stencilName = json.asString('stencilName'),
        type = json.asString('type'),
        updatedAt = json.asString('updatedAt'),
        authKey = json.asString('authKey'),
        cdnRes = json.asBean(
            'cdnRes', (v) => CdnRsp.fromJson(Map<String, dynamic>.from(v)));

  static dynamic toBean(dynamic json) => AiStencilModel.fromJson(json);
}

class AiFaceCustomCreateStencilResp {
  final String orderNo;

  AiFaceCustomCreateStencilResp.fromJson(Map<String, dynamic> json)
      : orderNo = json['orderNo'];

  static dynamic toBean(dynamic json) =>
      AiFaceCustomCreateStencilResp.fromJson(json);
}

class AiRcRecordV2Model {
  int? amount;
  int? apiNumberType;
  int? appeal;
  int? appealNum;
  bool? backMoney;
  List<String>? bgUserNames;
  bool? canBackMoney;
  String? coverImg;
  String? createdAt;
  List<String>? fileNames;
  String? id;
  bool? isDel;
  bool? isFree;
  bool? manualStatus;
  String? originalImg;
  int? playTime;
  String? remark;
  int? retryNum;
  bool? shardStatus;
  int? source;
  String? sourcePath;
  String? status;
  String? stencilId;
  String? stencilName;
  String? tradeNo;
  int? type;
  String? updatedAt;
  int? userId;

  AiRcRecordV2Model({
    this.amount,
    this.apiNumberType,
    this.appeal,
    this.appealNum,
    this.backMoney,
    this.bgUserNames,
    this.canBackMoney,
    this.coverImg,
    this.createdAt,
    this.fileNames,
    this.id,
    this.isDel,
    this.isFree,
    this.manualStatus,
    this.originalImg,
    this.playTime,
    this.remark,
    this.retryNum,
    this.shardStatus,
    this.source,
    this.sourcePath,
    this.status,
    this.stencilId,
    this.stencilName,
    this.tradeNo,
    this.type,
    this.updatedAt,
    this.userId,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('amount', this.amount)
      ..put('apiNumberType', this.apiNumberType)
      ..put('appeal', this.appeal)
      ..put('appealNum', this.appealNum)
      ..put('backMoney', this.backMoney)
      ..put('bgUserNames', this.bgUserNames)
      ..put('canBackMoney', this.canBackMoney)
      ..put('coverImg', this.coverImg)
      ..put('createdAt', this.createdAt)
      ..put('fileNames', this.fileNames)
      ..put('id', this.id)
      ..put('isDel', this.isDel)
      ..put('isFree', this.isFree)
      ..put('manualStatus', this.manualStatus)
      ..put('originalImg', this.originalImg)
      ..put('playTime', this.playTime)
      ..put('remark', this.remark)
      ..put('retryNum', this.retryNum)
      ..put('shardStatus', this.shardStatus)
      ..put('source', this.source)
      ..put('sourcePath', this.sourcePath)
      ..put('status', this.status)
      ..put('stencilId', this.stencilId)
      ..put('stencilName', this.stencilName)
      ..put('tradeNo', this.tradeNo)
      ..put('type', this.type)
      ..put('updatedAt', this.updatedAt)
      ..put('userId', this.userId);
  }

  AiRcRecordV2Model.fromJson(Map<String, dynamic> json) {
    this.amount = json.asInt('amount');
    this.apiNumberType = json.asInt('apiNumberType');
    this.appeal = json.asInt('appeal');
    this.appealNum = json.asInt('appealNum');
    this.backMoney = json.asBool('backMoney');
    this.bgUserNames = json.asList<String>('bgUserNames', null);
    this.canBackMoney = json.asBool('canBackMoney');
    this.coverImg = json.asString('coverImg');
    this.createdAt = json.asString('createdAt');
    this.fileNames = json.asList<String>('fileNames', null);
    this.id = json.asString('id');
    this.isDel = json.asBool('isDel');
    this.isFree = json.asBool('isFree');
    this.manualStatus = json.asBool('manualStatus');
    this.originalImg = json.asString('originalImg');
    this.playTime = json.asInt('playTime');
    this.remark = json.asString('remark');
    this.retryNum = json.asInt('retryNum');
    this.shardStatus = json.asBool('shardStatus');
    this.source = json.asInt('source');
    this.sourcePath = json.asString('sourcePath');
    this.status = json.asString('status');
    this.stencilId = json.asString('stencilId');
    this.stencilName = json.asString('stencilName');
    this.tradeNo = json.asString('tradeNo');
    this.type = json.asInt('type');
    this.updatedAt = json.asString('updatedAt');
    this.userId = json.asInt('userId');
  }

  static AiRcRecordV2Model toBean(Map<String, dynamic> json) =>
      AiRcRecordV2Model.fromJson(json);
}

class AiHandleRecordModel {
  int? amount;
  int? apiNumberType;
  int? appeal;
  int? appealNum;
  bool? backMoney;
  List<String>? bgUserNames;
  bool? canBackMoney;
  String? coverImg;
  String? createdAt;
  List<String>? fileNames;
  String? id;
  bool? isDel;
  bool? isFree;
  bool? manualStatus;
  String? originalImg;
  int? playTime;
  String? remark;
  int? retryNum;
  bool? shardStatus;
  int? source;
  String? sourcePath;
  String? status;
  String? stencilId;
  String? stencilName;
  String? tradeNo;
  int? type;
  String? updatedAt;
  int? userId;

  AiHandleRecordModel({
    this.amount,
    this.apiNumberType,
    this.appeal,
    this.appealNum,
    this.backMoney,
    this.bgUserNames,
    this.canBackMoney,
    this.coverImg,
    this.createdAt,
    this.fileNames,
    this.id,
    this.isDel,
    this.isFree,
    this.manualStatus,
    this.originalImg,
    this.playTime,
    this.remark,
    this.retryNum,
    this.shardStatus,
    this.source,
    this.sourcePath,
    this.status,
    this.stencilId,
    this.stencilName,
    this.tradeNo,
    this.type,
    this.updatedAt,
    this.userId,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('amount', this.amount)
      ..put('apiNumberType', this.apiNumberType)
      ..put('appeal', this.appeal)
      ..put('appealNum', this.appealNum)
      ..put('backMoney', this.backMoney)
      ..put('bgUserNames', this.bgUserNames)
      ..put('canBackMoney', this.canBackMoney)
      ..put('coverImg', this.coverImg)
      ..put('createdAt', this.createdAt)
      ..put('fileNames', this.fileNames)
      ..put('id', this.id)
      ..put('isDel', this.isDel)
      ..put('isFree', this.isFree)
      ..put('manualStatus', this.manualStatus)
      ..put('originalImg', this.originalImg)
      ..put('playTime', this.playTime)
      ..put('remark', this.remark)
      ..put('retryNum', this.retryNum)
      ..put('shardStatus', this.shardStatus)
      ..put('source', this.source)
      ..put('sourcePath', this.sourcePath)
      ..put('status', this.status)
      ..put('stencilId', this.stencilId)
      ..put('stencilName', this.stencilName)
      ..put('tradeNo', this.tradeNo)
      ..put('type', this.type)
      ..put('updatedAt', this.updatedAt)
      ..put('userId', this.userId);
  }

  AiHandleRecordModel.fromJson(Map<String, dynamic> json) {
    this.amount = json.asInt('amount');
    this.apiNumberType = json.asInt('apiNumberType');
    this.appeal = json.asInt('appeal');
    this.appealNum = json.asInt('appealNum');
    this.backMoney = json.asBool('backMoney');
    this.bgUserNames = json.asList<String>('bgUserNames', null);
    this.canBackMoney = json.asBool('canBackMoney');
    this.coverImg = json.asString('coverImg');
    this.createdAt = json.asString('createdAt');
    this.fileNames = json.asList<String>('fileNames', null);
    this.id = json.asString('id');
    this.isDel = json.asBool('isDel');
    this.isFree = json.asBool('isFree');
    this.manualStatus = json.asBool('manualStatus');
    this.originalImg = json.asString('originalImg');
    this.playTime = json.asInt('playTime');
    this.remark = json.asString('remark');
    this.retryNum = json.asInt('retryNum');
    this.shardStatus = json.asBool('shardStatus');
    this.source = json.asInt('source');
    this.sourcePath = json.asString('sourcePath');
    this.status = json.asString('status');
    this.stencilId = json.asString('stencilId');
    this.stencilName = json.asString('stencilName');
    this.tradeNo = json.asString('tradeNo');
    this.type = json.asInt('type');
    this.updatedAt = json.asString('updatedAt');
    this.userId = json.asInt('userId');
  }

  static dynamic toBean(dynamic json) => AiHandleRecordModel.fromJson(json);
}

class AiHandleRecordModelResp {
  final String domain;
  final List<AiHandleRecordModel> data;

  AiHandleRecordModelResp.fromJson(Map<String, dynamic> json)
      : domain = json.asString('domain'),
        data = json.asList('data', AiHandleRecordModel.toBean) ?? [];
}

// //普通的，没有申诉信息
// class AiRecordModel {
//   final String fileName;
//   final AiRecordStatus status;
//   final String stencilName;
//   final String tradeNo;

//   AiRecordModel.fromJson(Map<String, dynamic> json)
//       : fileName = json.asString('fileName'),
//         status = json.asString('status', AiRecordStatusEnum.none),
//         stencilName = json.asString('stencilName'),
//         tradeNo = json.asString('tradeNo');

//   static dynamic toBean(dynamic json) => AiRecordModel.fromJson(json);
// }
