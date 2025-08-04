import 'package:json2dart_safe/json2dart.dart';

class IncomeStatModel{
  double? gold;
  double? lastSevenDayIncome;
  double? todayIncome;
  double? totalIncome;

  IncomeStatModel({this.gold,this.lastSevenDayIncome,this.todayIncome,this.totalIncome,});

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('gold',this.gold)
      ..put('lastSevenDayIncome',this.lastSevenDayIncome)
      ..put('todayIncome',this.todayIncome)
      ..put('totalIncome',this.totalIncome);
  }

  IncomeStatModel.fromJson(Map<String, dynamic> json) {
    this.gold=json.asDouble('gold');
    this.lastSevenDayIncome=json.asDouble('lastSevenDayIncome');
    this.todayIncome=json.asDouble('todayIncome');
    this.totalIncome=json.asDouble('totalIncome');
  }

  static IncomeStatModel toBean(Map<String, dynamic> json) => IncomeStatModel.fromJson(json);
}