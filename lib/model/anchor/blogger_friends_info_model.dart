import 'package:json2dart_safe/json2dart.dart';

class BloggerFriendsInfoModel {
  bool attention;
  bool friend;
  bool needPay;

  void onToggleAttentionSuccess() => attention = !attention;
  void onToggleFriendSuccess() => friend = !friend;

  BloggerFriendsInfoModel.fromJson(Map<String, dynamic> json)
      : attention = json.asBool('attention'),
        friend = json.asBool('friend'),
        needPay = json.asBool('needPay', true);

  static dynamic toBean(dynamic json) => BloggerFriendsInfoModel.fromJson(json);
}
