import 'package:json2dart_safe/json2dart.dart';

import 'check_in_gift_model.dart';

class CheckInInfoModel {
  bool? checked;
  int? checkinDays;
  List<CheckinResList>? checkinResList;

  CheckInInfoModel({
    this.checked,
    this.checkinDays,
    this.checkinResList,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('checked', this.checked)
      ..put('checkinDays', this.checkinDays)
      ..put('checkinResList',
          this.checkinResList?.map((v) => v.toJson()).toList());
  }

  CheckInInfoModel.fromJson(Map<String, dynamic> json) {
    this.checked = json.asBool('checked');
    this.checkinDays = json.asInt('checkinDays');
    checkinResList = json.asList<CheckinResList>('checkinResList',
        (v) => CheckinResList.fromJson(Map<String, dynamic>.from(v)));
  }

  static CheckInInfoModel toBean(Map<String, dynamic> json) =>
      CheckInInfoModel.fromJson(json);
}

class CheckinResList {
  List<CheckInGiftModel>? checkInGifts;
  int? checkinNo;
  int? checkinType;
  String? desc;
  String? id;

  CheckinResList({
    this.checkInGifts,
    this.checkinNo,
    this.checkinType,
    this.desc,
    this.id,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('checkInGifts', this.checkInGifts?.map((v) => v.toJson()).toList())
      ..put('checkinNo', this.checkinNo)
      ..put('checkinType', this.checkinType)
      ..put('desc', this.desc)
      ..put('id', this.id);
  }

  CheckinResList.fromJson(Map<String, dynamic> json) {
    checkInGifts = json.asList<CheckInGiftModel>('checkInGifts',
        (v) => CheckInGiftModel.fromJson(Map<String, dynamic>.from(v)));
    this.checkinNo = json.asInt('checkinNo');
    this.checkinType = json.asInt('checkinType');
    this.desc = json.asString('desc');
    this.id = json.asString('id');
  }
}
