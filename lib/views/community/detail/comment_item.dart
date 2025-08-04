import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:live_app/assets/styles.dart';
import 'package:live_app/components/circle_image.dart';
import 'package:live_app/components/easy_toast.dart';
import 'package:live_app/components/image_upload/image_comm.dart';
import 'package:live_app/components/image_view.dart';
import 'package:live_app/components/image_viewer/image_viewer_sheet.dart';
import 'package:live_app/generate/app_image_path.dart';
import 'package:live_app/http/api/api.dart';
import 'package:live_app/http/http_service.dart';
import 'package:live_app/model/comment/comment_dynamic_model.dart';
import 'package:live_app/model/comment/comment_send_model.dart';
import 'package:live_app/services/user_service.dart';
import 'package:live_app/utils/ad_jump.dart';
import 'package:live_app/utils/color.dart';
import 'package:live_app/utils/extension.dart';
import 'package:live_app/utils/utils.dart';
import 'package:live_app/views/community/detail/comment_list.dart';
import 'package:live_app/views/community/list/vip_resource.dart';

typedef CommentsType = int;

abstract class CommentTypeEnumValue {
  static const CommentsType topic = 1;
}

class CommentItem extends StatefulWidget {
  const CommentItem({
    super.key,
    required this.reply,
    required this.comment,
    this.hasMore = true,
    this.type,
  });

  final Function reply;
  final CommentDynamicModel comment;
  final bool? hasMore;
  final CommentsType? type;

  @override
  State createState() => _CommentItem();
}

class _CommentItem extends State<CommentItem> {
  ValueNotifier<bool> isLike = ValueNotifier(false);
  ValueNotifier<int> fakeLikes = ValueNotifier(0);
  ValueNotifier<String> defaultText = ValueNotifier('');
  TextEditingController commTextController = TextEditingController();
  CommentSendModel params = CommentSendModel.fromJson({});
  FocusNode focusNode = FocusNode();

  //点赞
  void handleLike(bool like) async {
    await httpInstance.post(
      url: widget.type == CommentTypeEnumValue.topic
          ? 'community/dynamic/comment/${like ? 'unLike' : 'saveLike'}'
          : '/gossip/comment/${like ? 'unLike' : 'saveLike'}',
      body: {'commentId': widget.comment.commentId},
    );
    if (like) {
      fakeLikes.value -= 1;
    } else {
      fakeLikes.value += 1;
    }
    isLike.value = !like;
  }

  //评论
  void handleComment() async {
    params.content = commTextController.text;
    if (params.content!.isEmpty && params.img == null) {
      EasyToast.show('评论内容不能为空');
      return;
    }
    try {
      await httpInstance.post(
        url: widget.type == CommentTypeEnumValue.topic
            ? 'community/dynamic/saveComment'
            : '/gossip/saveComment',
        body: params.toJson(),
      );
      params = CommentSendModel.fromJson({
        'parentId': 0,
        'topId': 0,
      });
      final UserService userService = Get.find();
      EasyToast.show(userService.isVipMax ? '评论成功' : '评论成功，请等待审核');
      // ignore: empty_catches
    } catch (e) {}
    commTextController.text = '';
    focusNode.unfocus();
  }

  //回复列表
  void showCommBack() {
    final us = Get.find<UserService>().user;
    showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        constraints: BoxConstraints(maxHeight: 700.w),
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16.w),
                topRight: Radius.circular(16.w))),
        builder: (BuildContext context) {
          return Scaffold(
            backgroundColor: Colors.transparent,
            body: Flex(
              direction: Axis.vertical,
              children: [
                Stack(
                  children: [
                    Container(
                      width: 368.w,
                      alignment: Alignment.center,
                      padding: EdgeInsets.symmetric(vertical: 30.w),
                      child: Text(
                        '更多回复',
                        style: TextStyle(
                            color: COLOR.hexColor('#333'),
                            fontSize: 15.w,
                            fontWeight: FontWeight.w600),
                      ),
                    ),
                    Positioned(
                      left: 0,
                      top: 24.w,
                      child: Icon(
                        size: 30.w,
                        color: COLOR.color_999999,
                        Icons.clear,
                      ).onOpaqueTap(() {
                        Navigator.pop(context);
                      }),
                    )
                  ],
                ),
                Expanded(
                    child: CustomScrollView(
                  slivers: [
                    CommentItem(
                      reply: (CommentSendModel v, String t) {
                        focusNode.requestFocus();
                        defaultText.value = '回复@$t';
                        params.parentId = 0;
                        params.topId = 0;
                      },
                      comment: widget.comment,
                      hasMore: false,
                    ).sliver,
                    Container(
                      height: 1.w,
                      color: COLOR.hexColor('#ececec'),
                    ).sliver,
                    SliverPadding(padding: EdgeInsets.only(top: 30.w)),
                    CommentList(
                      gossipId: widget.comment.gossipId!,
                      parentId: widget.comment.commentId,
                      hasMore: false,
                      reply: (CommentSendModel v, String t) {
                        focusNode.requestFocus();
                        defaultText.value = '回复@$t';
                        params = v;
                      },
                    )
                  ],
                )),
                Container(
                  height: 110.w,
                  color: Colors.white,
                  child: Row(
                    children: [
                      SizedBox(
                        width: 36.w,
                        height: 36.w,
                        child: CircleImage(
                          url: us.logo,
                        ),
                      ).padding(EdgeInsets.only(left: 6.w, right: 20.w)),
                      Container(
                        width: 202.w,
                        height: 36.w,
                        alignment: Alignment.center,
                        clipBehavior: Clip.hardEdge,
                        decoration: BoxDecoration(
                            color: COLOR.hexColor('#ededed'),
                            borderRadius: BorderRadius.circular(18.w)),
                        child: ValueListenableBuilder(
                            valueListenable: defaultText,
                            builder: (context, value, child) {
                              return TextField(
                                maxLines: 1,
                                focusNode: focusNode,
                                style: TextStyle(
                                    color: Colors.black, fontSize: 13.w),
                                controller: commTextController,
                                onSubmitted: (value) {
                                  params.content = value;
                                  handleComment();
                                },
                                decoration: InputDecoration(
                                    isCollapsed: true,
                                    contentPadding: EdgeInsets.only(left: 16.w),
                                    hintText: value,
                                    hintStyle: TextStyle(
                                        color: COLOR.hexColor('#908c9b'),
                                        fontSize: 12.w),
                                    enabledBorder: const UnderlineInputBorder(
                                        borderSide: BorderSide(
                                            color: Color.fromRGBO(0, 0, 0, 0))),
                                    focusedBorder: const UnderlineInputBorder(
                                        borderSide: BorderSide(
                                            color:
                                                Color.fromRGBO(0, 0, 0, 0)))),
                              );
                            }),
                      ),
                      Expanded(
                          child: Row(
                        children: [
                          Padding(padding: EdgeInsets.only(left: 12.w)),
                          ImageComm(
                            limit: 3,
                            success: (v) {
                              params.img = v;
                            },
                          ),
                          Padding(padding: EdgeInsets.only(left: 16.w)),
                          Image.asset(
                            AppImagePath.community_comment_send,
                            width: 20.w,
                            height: 20.w,
                            fit: BoxFit.fill,
                          ).onOpaqueTap(() {
                            handleComment();
                          }),
                        ],
                      ))
                    ],
                  ),
                ),
              ],
            ).padding(EdgeInsets.symmetric(horizontal: 16.w)),
          ).onOpaqueTap(() {
            focusNode.unfocus();
          });
        });
  }

  Future commentPraise(int commentId, bool isLike) async {
    final resp = await Api.commentPraise(
      commentId: commentId,
      isLike: isLike,
    );

    if (resp) {
      setState(() {
        int fakeLikes = widget.comment.fakeLikes ?? 0;
        if (isLike) {
          fakeLikes = fakeLikes - 1;
        } else {
          fakeLikes = fakeLikes + 1;
        }
        bool like = widget.comment.isLike ?? false;
        widget.comment.fakeLikes = fakeLikes;
        widget.comment.isLike = !like;
      });
    }
  }

  @override
  initState() {
    defaultText.value = '回复@${widget.comment.nickName}';
    params = widget.type == CommentTypeEnumValue.topic
        ? CommentSendModel.fromJson({
            'parentId': widget.comment.commentId,
            'topId': widget.comment.commentId,
            'dynamicId': widget.comment.gossipId
          })
        : CommentSendModel.fromJson({
            'parentId': widget.comment.commentId,
            'topId': widget.comment.commentId,
            'gossipId': widget.comment.gossipId
          });
    isLike.value = widget.comment.isLike!;
    fakeLikes.value = widget.comment.fakeLikes!;
    super.initState();
  }

  @override
  void dispose() {
    commTextController.dispose();
    focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Expanded(
                    child: Row(
                  children: <Widget>[
                    CircleImage(
                      url: widget.comment.logo ?? '',
                      size: 40.w,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Row(
                          children: <Widget>[
                            Text(
                              widget.comment.nickName ?? '',
                              style: TextStyle(
                                color: widget.comment.officialComment == true
                                    ? COLOR.color_ff3c4d
                                    : COLOR.color_1a1a1a,
                                fontSize: 12.w,
                              ),
                            ),
                            if ((widget.comment.vipType ?? 0) > 0)
                              Image.asset(
                                VipResource.getVipRes(
                                    widget.comment.vipType ?? 1),
                                width: 38.w,
                                height: 17.w,
                              ).marginOnly(left: 5.w),
                          ],
                        ),
                        Text(
                          Utils.dateAgo(widget.comment.createdAt ?? ''),
                          style: TextStyle(
                            color: COLOR.color_919192,
                            fontSize: 12.w,
                          ),
                        ),
                      ],
                    ).marginOnly(left: 5.w),
                  ],
                )),
                Column(
                  children: <Widget>[
                    Image.asset(
                      widget.comment.isLike == true
                          ? AppImagePath.community_comment_praise
                          : AppImagePath.community_comment_praise_no,
                      width: 16.w,
                      height: 17.w,
                    ),
                    Text(
                      Utils.numFmt(widget.comment.fakeLikes ?? 0),
                      style: TextStyle(
                        color: COLOR.color_919192,
                        fontSize: 12.w,
                      ),
                    ),
                  ],
                ).onOpaqueTap(() {
                  commentPraise(widget.comment.commentId ?? 0,
                      widget.comment.isLike ?? false);
                }),
              ],
            ),
            //图片
            if ((widget.comment.img ?? '').isNotEmpty)
              ImageView(
                src: widget.comment.img ?? '',
                width: 290.w,
                height: 150.w,
                fit: BoxFit.cover,
                borderRadius: Styles.borderRadius.m,
              ).marginOnly(left: 45.w, top: 10.w).onOpaqueTap(() {
                focusNode.unfocus();
                imageViewerSheet(widget.comment.img ?? '');
              }),
            //评论内容
            if (widget.comment.content != null && widget.comment.content != '')
              Text(
                widget.comment.content ?? '',
                style: TextStyle(
                  color: widget.comment.officialComment == true
                      ? COLOR.color_ff3c4d
                      : COLOR.color_333333,
                  fontSize: 14.w,
                  fontWeight: FontWeight.w500,
                ),
              ).marginOnly(left: 45.w, top: 10.w),
          ],
        ).onOpaqueTap(() {
          if (widget.comment.jump == true) {
            kAdjump(widget.comment.jumpUrl, 0);
          }
        }),
        //回复
        if (widget.comment.officialComment != true)
          widget.comment.replyNum! > 0 && widget.hasMore == true
              ? Text(
                  '查看 ${widget.comment.replyNum} 条回复>',
                  style: TextStyle(
                    color: COLOR.color_8e8e93,
                    fontSize: 11.w,
                  ),
                ).marginOnly(left: 45.w, top: 5.w).onOpaqueTap(() {
                  // showCommBack();
                  widget.reply(params, widget.comment.nickName);
                })
              : Text(
                  '回复 >',
                  style: TextStyle(
                    color: COLOR.color_8e8e93,
                    fontSize: 11.w,
                  ),
                ).marginOnly(left: 45.w, top: 5.w).onOpaqueTap(() {
                  widget.reply(params, widget.comment.nickName);
                }),
      ],
    );
  }
}
