import 'package:json2dart_safe/json2dart.dart';
import 'package:live_app/model/community/creator_model.dart';

class CommentDynamicModel {
  int? beUserId;
  String? beUserName;
  int? commentId;
  String? content;
  String? createdAt;
  int? fakeLikes;
  int? gossipId;
  int? videoId;
  int? dynamicId;
  String? id;
  // List<String>? img;
  String? img;
  bool? isLike;
  bool? jump;
  int? jumpType;
  String? jumpUrl;
  String? logo;
  String? nickName;
  bool? officialComment;
  int? parentId;
  int? replyNum;
  int? type;
  int? userId;
  int? vipType;
  CreatorModel? creator;

  List<CommentDynamicModel>? replys;///回复信息
  bool? expand;///是否展开

  CommentDynamicModel({
    this.beUserId,
    this.beUserName,
    this.commentId,
    this.content,
    this.createdAt,
    this.fakeLikes,
    this.gossipId,
    this.videoId,
    this.dynamicId,
    this.id,
    this.img,
    this.isLike,
    this.jump,
    this.jumpType,
    this.jumpUrl,
    this.logo,
    this.nickName,
    this.officialComment,
    this.parentId,
    this.replyNum,
    this.type,
    this.userId,
    this.vipType,
    this.creator,
    this.replys,
    this.expand,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('beUserId', beUserId)
      ..put('beUserName', beUserName)
      ..put('commentId', commentId)
      ..put('content', content)
      ..put('createdAt', createdAt)
      ..put('fakeLikes', fakeLikes)
      ..put('gossipId', gossipId)
      ..put('id', id)
      ..put('img', img)
      ..put('isLike', isLike)
      ..put('jump', jump)
      ..put('jumpType', jumpType)
      ..put('jumpUrl', jumpUrl)
      ..put('logo', logo)
      ..put('nickName', nickName)
      ..put('officialComment', officialComment)
      ..put('parentId', parentId)
      ..put('replyNum', replyNum)
      ..put('type', type)
      ..put('userId', userId)
      ..put('vipType', vipType)
      ..put('videoId', videoId)
      ..put('creator', creator)
      ..put('dynamicId', dynamicId)
      ..put('replys', replys?.map((v)=>v.toJson()).toList())
      ..put('expand', expand);
  }

  CommentDynamicModel.fromJson(Map<String, dynamic> json) {
    beUserId = json.asInt('beUserId');
    beUserName = json.asString('beUserName');
    commentId = json.asInt('commentId');
    content = json.asString('content');
    createdAt = json.asString('createdAt');
    fakeLikes = json.asInt('fakeLikes');
    gossipId = json.asInt('gossipId');
    id = json.asString('id');
    // img = json.asList<String>('img', null);
    img = json.asString('img');
    isLike = json.asBool('isLike');
    jump = json.asBool('jump');
    jumpType = json.asInt('jumpType');
    jumpUrl = json.asString('jumpUrl');
    logo = json.asString('logo');
    nickName = json.asString('nickName');
    officialComment = json.asBool('officialComment');
    parentId = json.asInt('parentId');
    replyNum = json.asInt('replyNum');
    type = json.asInt('type');
    userId = json.asInt('userId');
    dynamicId = json.asInt('dynamicId');
    videoId = json.asInt('videoId');
    expand = json.asBool('expand');
    replys = json.asList<CommentDynamicModel>(
      'replys',
          (v) => CommentDynamicModel.fromJson(Map<String, dynamic>.from(v)),
    );
  }

  static CommentDynamicModel toBean(Map<String, dynamic> json) =>
      CommentDynamicModel.fromJson(json);
}
