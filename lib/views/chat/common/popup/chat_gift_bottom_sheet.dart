import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tencent_cloud_chat_common/utils/tencent_cloud_chat_utils.dart';

import '../../../../assets/styles.dart';
import '../../../../components/base_refresh/base_refresh_simple_controller.dart';
import '../../../../components/base_refresh/base_refresh_simple_widget.dart';
import '../../../../components/easy_button.dart';
import '../../../../components/easy_toast.dart';
import '../../../../components/get_builder.dart';
import '../../../../components/grid_view/heighted_grid_view.dart';
import '../../../../components/popup/bottomsheet/abstract_bottom_sheet.dart';
import '../../../../components/popup/dialog/future_loading_dialog.dart';
import '../../../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import '../../../../event_bus/event_bus.dart';
import '../../../../event_bus/events/chat_send_bag_gift_event.dart';
import '../../../../generate/app_image_path.dart';
import '../../../../http/api/api.dart';
import '../../../../http/base_repsponse_model.dart';
import '../../../../model/gift/gift_model.dart';
import '../../../../model/gift/user_bag_model.dart';
import '../../../../routes/app_routes_jump.dart';
import '../../../../services/user_service.dart';
import '../../../../tencent_cloud/tencent_cloud_chat_extenstion.dart';
import '../../../../tencent_cloud/tencent_cloud_chat_utils_ex.dart';
import '../../../../utils/color.dart';
import '../../../../utils/enum.dart';
import '../../../../utils/extension.dart';
import '../chat_gift_cell.dart';
import '../chat_to_wallet_text_widget.dart';
import '../chat_user_bag_cell.dart';

class ChatGiftBottomSheet extends AbstractBottomSheet {
  final String? userID;
  final String? groupID;

  // ChatGiftBottomSheet({this.userID, this.groupID})
  //     : super(isScrolledControlled: true);

  // 当前只支持个人
  ChatGiftBottomSheet.user(this.userID)
      : assert(TencentCloudChatUtils.checkString(userID) != null,
            'ChatGiftBottomSheet empty userID'),
        groupID = null,
        super(isScrolledControlled: true);

  @override
  Widget build() => _Widget(userID: userID, groupID: groupID);
}

class _Widget extends StatefulWidget {
  final String? userID;
  final String? groupID;
  const _Widget({this.userID, this.groupID});
  @override
  State<_Widget> createState() => _WidgetState();
}

class _WidgetState extends State<_Widget> with SingleTickerProviderStateMixin {
  static final tabs = ['礼物', '背包'];
  static const tabIndexGift = 0;
  static const tabIndexBag = 1;
  GiftModel? gift;
  UserBagModel? userBag;
  late final TabController _tabController;

  @override
  void initState() {
    _tabController = TabController(length: tabs.length, vsync: this);
    super.initState();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<bool> _onTapGiveInner(int tabIndex) async {
    if (TencentCloudChatUtils.checkString(widget.userID) == null) {
      return false;
    }
    final toUserId = widget.userID!.intUserId;
    late BaseRespModel resp;
    if (tabIndex == tabIndexGift) {
      if (gift == null) return false;
      resp = await Api.giveGiftByGold(
        giftId: gift!.id,
        toUserId: toUserId,
      );
      if (resp.success) {
        Get.find<UserService>().updateAPIAssetsInfo();
        await TencentCloudChatUtilsEx.sendGiftMessage(
          gift!,
          userID: widget.userID,
          groupID: widget.groupID,
        );
        return true;
      }
    } else if (tabIndex == tabIndexBag) {
      if (userBag == null) return false;
      resp = await Api.giveGiftFromBag(
        bagId: userBag!.id,
        toUserId: toUserId,
      );
      if (resp.success) {
        EventBusInst.fire(ChatSendBagGiftEvent(this.userBag!.id));
        final userBag = this.userBag;
        this.userBag = null; // 置空
        await TencentCloudChatUtilsEx.sendUserBagGiftMessage(
          userBag!,
          userID: widget.userID,
          groupID: widget.groupID,
        );
        return true;
      }
    }
    return false;
  }

  Future<void> _onTapGive() async {
    final tabIndex = _tabController.index;
    // 金币计算规则比较多，这里不在前端检查金币
    final future = _onTapGiveInner(tabIndex);
    final ok = await FutureLoadingDialog(future).show();
    if (ok == true) {
      EasyToast.show('赠送成功');
    }
  }

  void _onGiftSelected(GiftModel? gift) => this.gift = gift;

  void _onUserGiftSelected(UserBagModel? gift) => userBag = gift;

  Widget _buildTabBar() => TabBar(
        controller: _tabController,
        tabs: tabs.map((e) => Text(e)).toList(),
        indicator: EasyFixedIndicator(
          color: COLOR.chatPrimary,
          width: 22.w,
          height: 3.w,
          borderRadius: Styles.borderRadius.all(1.w),
        ),
        labelStyle: TextStyle(
          color: COLOR.chatPrimary,
          fontSize: 14.w,
          fontWeight: FontWeight.w500,
        ),
        unselectedLabelStyle: TextStyle(
          color: COLOR.color_BCBCBC,
          fontSize: 14.w,
          fontWeight: FontWeight.w500,
        ),
        dividerColor: COLOR.transparent,
        tabAlignment: TabAlignment.center,
        indicatorPadding: EdgeInsets.only(bottom: -8.w),
        indicatorWeight: 0,
      );

  Widget _buildTabBarView() => TabBarView(
        controller: _tabController,
        children: [
          _GiftTab(onSelect: _onGiftSelected).keepAlive,
          _BagTab(onSelect: _onUserGiftSelected).keepAlive,
        ],
      );

  Widget _buildGiftWallEntry() => Image.asset(
        AppImagePath.chat_gift_wall_entry,
        width: 72.w,
        height: 33.w,
      ).onTap(() => Get.toAnchorGiftWall(null));

  Widget _buildFloatingLeft() => Obx(() {
        final assets = Get.find<UserService>().assets;
        final gold = assets.gold ?? 0;
        final diamond = assets.diamond ?? 0;
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '钱包金币: ${gold.toStringAsShort()}',
              style: TextStyle(
                color: COLOR.color_FDA836,
                fontSize: 14.w,
                fontWeight: FontWeight.w500,
              ),
            ),
            Row(
              children: [
                Text(
                  '背包钻石: ${diamond.toStringAsShort()}',
                  style: TextStyle(
                    color: COLOR.color_959595,
                    fontSize: 14.w,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                14.horizontalSpace,
                const ChatToWalletTextWidget(),
              ],
            )
          ],
        );
      });

  Widget _buildFloatingRight() => EasyButton(
        '赠送',
        textStyle: TextStyle(color: COLOR.white, fontSize: 12.w),
        backgroundColor: COLOR.chatPrimary,
        borderRadius: Styles.borderRadius.all(22.w),
        height: 28.w,
        width: 68.w,
        loadingColor: COLOR.white,
        onTap: _onTapGive,
      );

  Widget _buildFloating() => Container(
        color: COLOR.color_292929,
        padding: EdgeInsets.all(18.w),
        child: IntrinsicHeight(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(child: _buildFloatingLeft()),
              45.horizontalSpace,
              _buildFloatingRight(),
            ],
          ),
        ),
      );

  Widget _buildGiftTabs() => Stack(
        children: [
          Container(
            padding: EdgeInsets.only(top: 20.w),
            constraints: BoxConstraints(maxHeight: 0.55.sh),
            decoration: BoxDecoration(
              color: COLOR.color_292929,
              borderRadius: Styles.borderRadius.top(18.w),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildTabBar(),
                30.verticalSpaceFromWidth,
                Expanded(child: _buildTabBarView()),
              ],
            ),
          ),
          Positioned(
            top: 12.w,
            right: 0,
            child: _buildGiftWallEntry(),
          ),
        ],
      );

  @override
  Widget build(BuildContext context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildGiftTabs(),
          _buildFloating(),
        ],
      );
}

class _GiftTab extends StatelessWidget {
  final ValueCallback<GiftModel?> onSelect;
  const _GiftTab({required this.onSelect});

  void _onTap(_GiftTabController _, GiftModel gift) {
    if (_.selectedId.value == gift.id) {
      return;
    }
    _.selectedId.value = gift.id;
    onSelect(gift);
  }

  Widget _buildBody(_GiftTabController _) => CustomScrollView(
        slivers: [
          Obx(() {
            final selectedId = _.selectedId.value;
            return HeightedGridView.sliver(
              crossAxisCount: 4,
              itemCount: _.data.length,
              itemBuilder: (ctx, i) => ChatGiftCell(
                _.data[i],
                selected: selectedId == _.data[i].id,
                onTap: () => _onTap(_, _.data[i]),
              ),
              rowSepratorBuilder: (ctx, i) => 20.verticalSpaceFromWidth,
              rowMainAxisAlignment: MainAxisAlignment.start,
              columnSpacing: 14.w,
              noData: _.dataInited,
            );
          }),
        ],
      ).marginHorizontal(10.w);

  @override
  Widget build(BuildContext context) => LocalGetBuilder(
        init: _GiftTabController(),
        builder: (_) => BaseRefreshSimpleWidget(
          _,
          enableLoad: false,
          child: _buildBody(_),
        ),
      );
}

class _GiftTabController extends BaseRefreshSimpleController<GiftModel> {
  final selectedId = ''.obs;

  static final _cache = <GiftModel>[]; // 缓存
  var _refreshUseCache = true;

  @override
  bool get useObs => true;

  @override
  Future<List<GiftModel>?> dataFetcher(int page,
      {required bool isRefresh}) async {
    if (isRefresh && _refreshUseCache) {
      if (_cache.isNotEmpty) {
        _refreshUseCache = false;
        return _cache;
      }
    }
    final gifts = await Api.getAllGifts();
    if (gifts == null) return null;
    _cache.assignAll(gifts);
    return gifts;
  }

  @override
  bool noMoreChecker(List<GiftModel> resp) => true;
}

class _BagTab extends StatelessWidget {
  final ValueCallback<UserBagModel?> onSelect;
  const _BagTab({required this.onSelect});

  void _onTap(_BagTabController _, UserBagModel userBag) {
    if (_.selectedId.value == userBag.id) {
      return;
    }
    _.selectedId.value = userBag.id;
    onSelect(userBag);
  }

  Widget _buildBody(_BagTabController _) => CustomScrollView(
        slivers: [
          Obx(() {
            final selectedId = _.selectedId.value;
            return HeightedGridView.sliver(
              crossAxisCount: 4,
              itemCount: _.data.length,
              itemBuilder: (ctx, i) => ChatUserBagCell(
                _.data[i],
                selected: selectedId == _.data[i].id,
                onTap: () => _onTap(_, _.data[i]),
              ),
              rowSepratorBuilder: (ctx, i) => 20.verticalSpaceFromWidth,
              rowMainAxisAlignment: MainAxisAlignment.start,
              columnSpacing: 14.w,
              noData: _.dataInited,
            );
          }),
        ],
      ).marginHorizontal(10.w);

  @override
  Widget build(BuildContext context) => LocalGetBuilder(
        init: _BagTabController(),
        builder: (_) => BaseRefreshSimpleWidget(
          _,
          enableLoad: false,
          child: _buildBody(_),
        ),
      );
}

class _BagTabController extends BaseRefreshSimpleController<UserBagModel> {
  final selectedId = ''.obs;
  late final StreamSubscription subs;

  @override
  bool get useObs => true;

  @override
  Future<List<UserBagModel>?> dataFetcher(int page,
          {required bool isRefresh}) =>
      Api.getUserGifts();

  @override
  bool noMoreChecker(List<UserBagModel> resp) => true;

  @override
  void onInit() {
    super.onInit();
    subs = EventBusInst.listen<ChatSendBagGiftEvent>((event) {
      if (selectedId.value == event.bagId) {
        selectedId.value = '';
      }
      data.removeWhere((_) => _.id == event.bagId);
    });
  }

  @override
  void onClose() {
    super.onClose();
    subs.cancel();
  }
}
