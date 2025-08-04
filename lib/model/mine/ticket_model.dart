
import 'package:json2dart_safe/json2dart.dart';

class TicketModel{
  int? ticketType;
  int? ticketPrice;
  int? groupId;
  int? userId;

  TicketModel({this.ticketType,this.ticketPrice,this.groupId,this.userId,});

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('ticketType',this.ticketType)
      ..put('ticketPrice',this.ticketPrice)
      ..put('groupId',this.groupId)
      ..put('userId',this.userId);
  }

  TicketModel.fromJson(Map<String, dynamic> json) {
    this.ticketType=json.asInt('ticketType');
    this.ticketPrice=json.asInt('ticketPrice');
    this.groupId=json.asInt('groupId');
    this.userId=json.asInt('userId');
  }

  static TicketModel toBean(Map<String, dynamic> json) => TicketModel.fromJson(json);

  ///团票类型(1-月卡,2-季卡,3-年卡)
  String getTicketTypeStr(){
    if(ticketType==1){
      return "月卡";
    }else if(ticketType==2){
      return "季卡";
    }else if(ticketType==3){
      return "年卡";
    }
    return "";
  }



}