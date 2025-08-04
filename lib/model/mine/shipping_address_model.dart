import 'package:json2dart_safe/json2dart.dart';

class ShippingAddressModel{
  String? createdAt;
  int? defaultStatus;
  String? id;
  String? updatedAt;
  String? userAddress;
  int? userId;
  String? userName;
  String? userNumber;

  ShippingAddressModel({this.createdAt,this.defaultStatus,this.id,this.updatedAt,this.userAddress,this.userId,this.userName,this.userNumber,});

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('createdAt',this.createdAt)
      ..put('defaultStatus',this.defaultStatus)
      ..put('id',this.id)
      ..put('updatedAt',this.updatedAt)
      ..put('userAddress',this.userAddress)
      ..put('userId',this.userId)
      ..put('userName',this.userName)
      ..put('userNumber',this.userNumber);
  }

  ShippingAddressModel.fromJson(Map<String, dynamic> json) {
    this.createdAt=json.asString('createdAt');
    this.defaultStatus=json.asInt('defaultStatus');
    this.id=json.asString('id');
    this.updatedAt=json.asString('updatedAt');
    this.userAddress=json.asString('userAddress');
    this.userId=json.asInt('userId');
    this.userName=json.asString('userName');
    this.userNumber=json.asString('userNumber');
  }

  static ShippingAddressModel toBean(Map<String, dynamic> json) => ShippingAddressModel.fromJson(json);
}