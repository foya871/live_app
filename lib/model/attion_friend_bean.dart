class AttionFriendBean {
  int? userId;
  String? nickName;
  String? logo;
  Null? personSign;
  int? vipType;
  int? workNum;
  int? dynNum;
  int? bu;
  bool? attention;
  bool? blogger;
  String? age;
  List<dynamic>? userTags;

  AttionFriendBean(
      {this.userId,
      this.nickName,
      this.logo,
      this.personSign,
      this.vipType,
      this.workNum,
      this.dynNum,
      this.bu,
      this.attention,
      this.blogger,
      this.age,
      this.userTags});

  AttionFriendBean.fromJson(Map<String, dynamic> json) {
    userId = json['userId'];
    nickName = json['nickName'];
    logo = json['logo'];
    personSign = json['personSign'];
    vipType = json['vipType'];
    workNum = json['workNum'];
    dynNum = json['dynNum'];
    bu = json['bu'];
    attention = json['attention'];
    blogger = json['blogger'];
    age = json['age'];
    userTags = json['userTags'] ?? [];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userId'] = this.userId;
    data['nickName'] = this.nickName;
    data['logo'] = this.logo;
    data['personSign'] = this.personSign;
    data['vipType'] = this.vipType;
    data['workNum'] = this.workNum;
    data['dynNum'] = this.dynNum;
    data['bu'] = this.bu;
    data['attention'] = this.attention;
    data['blogger'] = this.blogger;
    data['userTags'] = this.userTags;
    return data;
  }
}
