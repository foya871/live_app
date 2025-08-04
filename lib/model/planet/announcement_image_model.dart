import 'package:json2dart_safe/json2dart.dart';

class AnnouncementImageModel{
  String? id;
  int? announcementType;
  String? announcementDesc;
  String? announcementImgUrl;
  int? announcementStatus;
  int? announcementJumpType;
  String? announcementJumpUrl;
  String? createdAt;
  String? updatedAt;

  AnnouncementImageModel({this.id,this.announcementType,this.announcementDesc,this.announcementImgUrl,this.announcementStatus,this.announcementJumpType,this.announcementJumpUrl,this.createdAt,this.updatedAt,});

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('id',this.id)
      ..put('announcementType',this.announcementType)
      ..put('announcementDesc',this.announcementDesc)
      ..put('announcementImgUrl',this.announcementImgUrl)
      ..put('announcementStatus',this.announcementStatus)
      ..put('announcementJumpType',this.announcementJumpType)
      ..put('announcementJumpUrl',this.announcementJumpUrl)
      ..put('createdAt',this.createdAt)
      ..put('updatedAt',this.updatedAt);
  }

  AnnouncementImageModel.fromJson(Map<String, dynamic> json) {
    this.id=json.asString('id');
    this.announcementType=json.asInt('announcementType');
    this.announcementDesc=json.asString('announcementDesc');
    this.announcementImgUrl=json.asString('announcementImgUrl');
    this.announcementStatus=json.asInt('announcementStatus');
    this.announcementJumpType=json.asInt('announcementJumpType');
    this.announcementJumpUrl=json.asString('announcementJumpUrl');
    this.createdAt=json.asString('createdAt');
    this.updatedAt=json.asString('updatedAt');
  }

  static AnnouncementImageModel toBean(Map<String, dynamic> json) => AnnouncementImageModel.fromJson(json);
}