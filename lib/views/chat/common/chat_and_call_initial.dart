import 'dart:async';
import 'dart:collection';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tencent_calls_uikit/tencent_calls_uikit.dart';
import 'package:tencent_cloud_chat_common/builders/tencent_cloud_chat_common_builders.dart';
import 'package:tencent_cloud_chat_common/components/component_config/tencent_cloud_chat_message_common_defines.dart';
import 'package:tencent_cloud_chat_common/components/component_config/tencent_cloud_chat_message_config.dart';
import 'package:tencent_cloud_chat_common/components/component_config/tencent_cloud_chat_user_config.dart';
import 'package:tencent_cloud_chat_common/components/component_event_handlers/tencent_cloud_chat_conversation_event_handlers.dart';
import 'package:tencent_cloud_chat_common/components/component_event_handlers/tencent_cloud_chat_message_event_handlers.dart';
import 'package:tencent_cloud_chat_common/components/component_options/tencent_cloud_chat_message_options.dart';
import 'package:tencent_cloud_chat_common/components/tencent_cloud_chat_components_utils.dart';
import 'package:tencent_cloud_chat_common/controller/tencent_cloud_chat_controller.dart';
import 'package:tencent_cloud_chat_common/data/basic/tencent_cloud_chat_basic_data.dart';
import 'package:tencent_cloud_chat_common/data/conversation/tencent_cloud_chat_conversation_data.dart';
import 'package:tencent_cloud_chat_common/data/message/tencent_cloud_chat_message_data.dart';
import 'package:tencent_cloud_chat_common/data/theme/color/light.dart';
import 'package:tencent_cloud_chat_common/data/theme/tencent_cloud_chat_theme_model.dart';
import 'package:tencent_cloud_chat_common/models/tencent_cloud_chat_callbacks.dart';
import 'package:tencent_cloud_chat_common/models/tencent_cloud_chat_models.dart';
import 'package:tencent_cloud_chat_common/router/tencent_cloud_chat_route_names.dart';
import 'package:tencent_cloud_chat_common/tencent_cloud_chat.dart';
import 'package:tencent_cloud_chat_common/utils/tencent_cloud_chat_code_info.dart';
import 'package:tencent_cloud_chat_common/utils/tencent_cloud_chat_utils.dart';
import 'package:tencent_cloud_chat_common/widgets/dialog/tencent_cloud_chat_dialog.dart';
import 'package:tencent_cloud_chat_contact/tencent_cloud_chat_contact.dart';
import 'package:tencent_cloud_chat_conversation/tencent_cloud_chat_conversation.dart';
import 'package:tencent_cloud_chat_message/tencent_cloud_chat_message.dart';
import 'package:tencent_cloud_chat_message/tencent_cloud_chat_message_builders.dart';
import 'package:tencent_cloud_chat_message/tencent_cloud_chat_message_layout/special_case/tencent_cloud_chat_message_no_chat.dart';
import 'package:tencent_cloud_chat_message/tencent_cloud_chat_message_widgets/message_type_builders/tencent_cloud_chat_message_sound.dart';
import 'package:tencent_cloud_chat_plus/tencent_cloud_chat_plus.dart';
import 'package:tencent_cloud_chat_push/tencent_cloud_chat_push.dart';
// ignore: depend_on_referenced_packages
import 'package:tencent_cloud_uikit_core/tencent_cloud_uikit_core.dart';
import 'package:tencent_trtc_cloud/trtc_cloud.dart';
import 'package:tencent_trtc_cloud/trtc_cloud_def.dart';

import '../../../components/circle_image.dart';
import '../../../components/easy_toast.dart';
import '../../../components/image_view.dart';
import '../../../generate/app_image_path.dart';
import '../../../http/api/api.dart';
import '../../../model/chat/chat_models.dart';
import '../../../routes/app_routes_jump.dart';
import '../../../services/app_service.dart';
import '../../../services/storage_service.dart';
import '../../../services/user_service.dart';
import '../../../tencent_cloud/message_custom/message_custom_business_id.dart';
import '../../../tencent_cloud/message_custom/message_custom_gift.dart';
import '../../../tencent_cloud/message_custom/message_custom_recv_red_envelope.dart';
import '../../../tencent_cloud/message_custom/message_custom_send_red_envelope.dart';
import '../../../tencent_cloud/tencent_cloud_chat_extenstion.dart';
import '../../../utils/color.dart';
import '../../../utils/consts.dart';
import '../../../utils/logger.dart';
import 'chat_call_effect_initial.dart';
import 'chat_pm_owner_floating.dart';
import 'chat_ringtone_and_vibration.dart';
import 'message/call/chat_call_accepted_function_cell.dart';
import 'message/call/chat_call_callee_avatar_cell.dart';
import 'message/call/chat_call_callee_waiting_function_cell.dart';
import 'message/call/chat_call_caller_avatar_cell.dart';
import 'message/call/chat_call_caller_waiting_function_cell.dart';
import 'message/call/chat_call_waiting_desc_cell.dart';
import 'message/call/data/chat_call_report_observer.dart';
import 'message/call/data/chat_call_service.dart';
import 'message/call/data/chat_call_state_custom.dart';
import 'message/call/data/chat_group_member_info_cache.dart';
import 'message/chat_give_gift_message_cell.dart';
import 'message/chat_message_header_widget.dart';
import 'message/chat_message_input_cell.dart';
import 'message/chat_message_sender_name_cell.dart';
import 'message/chat_red_envelope_message_cell.dart';
import 'message/data/chat_free_pm_cache.dart';

enum ChatAndCallInitialReason {
  entryApp,
  userChange,
  sigExpiredSdk,
  sigExpiredCustom,
}

extension ChatAndCallInitialReasonEx on ChatAndCallInitialReason {
  bool get isSigExpire =>
      this == ChatAndCallInitialReason.sigExpiredSdk ||
      this == ChatAndCallInitialReason.sigExpiredCustom;
}

abstract class ChatAndCallInitial {
  static bool _initOnceFlag = false; // 只执行一次的
  static UserService get userService => Get.find<UserService>();
  // 短时间过期可能会收到多次,采用队列来避免这个问题
  static final _q = Queue<ChatAndCallInitialReason>();
  static DateTime? _lastSigExpireSuccessTime;
  static Completer<bool>? busying; // 同时只能发起一个
  static bool _startAppSent = false; // 一次启动只发一次
  static TRTCCloud? _trtcCloud;

  static Future<bool> init(ChatAndCallInitialReason reason) async {
    if (reason == ChatAndCallInitialReason.entryApp) {
      return _initInner(reason);
    }
    logger.d('${DateTime.now()} tencent init cause by $reason');
    _q.addLast(reason);
    _tryNext();
    return true;
  }

  static Future<bool> _initInner(ChatAndCallInitialReason reason) async {
    Api.sendJsonLog({
      'type': 'ChatAndCallInitial',
      'reason': reason.toString(),
    });

    _initOnce();

    final userID = userService.user.userId?.tencentUserID;
    if (userID == null) return false;
    final userSig = await _fetchChatUserSign();
    if (userSig == null) return false;

    await ChatRingtoneAndVibration.init();

    if (!await _initChatUIKit(userID, userSig)) {
      return false;
    }

    if (!await _initTRTC()) {
      return false;
    }
    if (!await _initPush(userSig)) {
      logger.d('_init push fail');
      // return false;
    }
    if (!await _initCallKit()) {
      return false;
    }

    // 不需要await
    ChatCallEffectInitial.init(userSig);
    return true;
  }

  static void _tryNext() async {
    if (_q.isEmpty) return;
    if (busying != null && !busying!.isCompleted) return;
    final reason = _q.removeFirst();
    if (reason.isSigExpire) {
      if (_lastSigExpireSuccessTime != null &&
          DateTime.now().difference(_lastSigExpireSuccessTime!).inSeconds <
              30) {
        // sig过期, 如果一定时间内反复发起，本次忽略
        busying = null;
        _tryNext();
        return;
      }
    }
    busying = Completer();

    _initInner(reason).then((ok) {
      if (ok && reason.isSigExpire) {
        _lastSigExpireSuccessTime = DateTime.now();
      }
      busying!.complete(ok);
      _tryNext();
    });
  }

  static Future<ChatUserSignResp?> _fetchChatUserSign() =>
      Api.fetchChatUserSign();

  static BuildContext get context => Get.context!;

  static Future<void> _onUserSigExpired() {
    return init(ChatAndCallInitialReason.sigExpiredSdk);
  }

  static _initOnce() {
    if (_initOnceFlag) return;
    Get.find<UserService>()
        .addListener(() => init(ChatAndCallInitialReason.userChange));

    _handleChatEventBus();

    _registerAllMessageCustom(); //多次执行也OK

    ChatGroupMemberInfoCacheManager.init();

    TencentCloudChatPlusNavigatorObserver.instance.setHandler(
      onPush: ({required name, required settings}) {
        Get.find<UserService>().updateAPIPrivateChatNum();
      },
      onPop: _handleTencentPagePopOrReplace,
      onReplace: _handleTencentPagePopOrReplace,
    );

    _initOnceFlag = true;
  }

  // static Future<bool> _initTUICallKit(
  //   String userID,
  //   ChatUserSignResp userSig,
  // ) async {
  //   TUIResult result = await TUICallKit.instance
  //       .login(userSig.sdkAppID, userID, userSig.userSig);
  //   if (result.code.isEmpty) {
  //     logger.d('Login success');
  //     return true;
  //   } else {
  //     logger.d('Login failed: ${result.code} ${result.message}');
  //     return false;
  //   }
  // }

  // Chat相关
  static Future<bool> _initChatUIKit(
    String userID,
    ChatUserSignResp userSig,
  ) async {
    TencentCloudChatCommonBuilders(
      commonAvatarBuilder: (
              {borderRadius,
              decoration,
              height,
              required imageList,
              required scene,
              width}) =>
          ImageView(
        src: imageList.firstOrNull ?? '',
        borderRadius: BorderRadius.circular(borderRadius ?? 0),
        width: width,
        height: height,
      ),
      networkImageCacheManager: defaultCustomCacheManager,
      messageSummaryGetter: TencentCloudChatPlusBuilders.getMessageSummary,
    );

    _initMessageSoundUrl();

    final theme = LightTencentCloudChatColors(
      primaryColor: COLOR.chatPrimary,
      conversationItemShowNameTextColor: COLOR.color_333333,
      conversationItemUnreadCountTextColor: COLOR.white,
      conversationItemIsPinedBgColor: COLOR.white,
      conversationItemNormalBgColor: COLOR.white,
      inputAreaIconColor: COLOR.chatPrimary,
      inputAreaBackground: COLOR.white,
      inputFieldBorderColor: COLOR.color_f4f4f4,
    );
    if (TencentCloudChatCoreController.hasInitialized) {
      final ok = await TencentCloudChat.controller.resetUIKit(
        shouldLogout: true,
        shouldUnInitSDK: true,
      );
      if (!ok) return false;
    }
    return TencentCloudChat.controller.initUIKit(
      config: TencentCloudChatConfig(
        themeConfig: TencentCloudChatThemeModel(
          lightTheme: theme,
          darkTheme: theme, // 固定为浅色
          // textStyle: TencentCloudChatTextStyle(),
        ),
        userConfig: TencentCloudChatUserConfig(
          useUserOnlineStatus: true,
          autoDownloadMultimediaMessage: true,
        ),
      ),
      options: TencentCloudChatInitOptions(
        sdkAppID: userSig.sdkAppID,
        userID: userID,
        userSig: userSig.userSig,
      ),
      components: TencentCloudChatInitComponentsRelated(
        usedComponentsRegister: [
          TencentCloudChatConversationManager.register,
          TencentCloudChatContactManager.register,
          TencentCloudChatMessageManager.register,
        ],
        componentConfigs: TencentCloudChatComponentConfigs(
          messageConfig: TencentCloudChatMessageConfig(
            showSelfAvatar: createDefaultValue(true),
            messageOfflinePushInfo: ({groupID, message, topicID, userID}) {
              return OfflinePushInfo(iOSSound: Consts.iosPushSound);
            },
            defaultMessageMenuConfig: ({groupID, topicID, userID}) =>
                TencentCloudChatMessageDefaultMessageMenuConfig(
              enableMessageForward: false,
            ),
            showMessageSenderName: ({groupID, topicID, userID}) =>
                TencentCloudChatUtils.checkString(groupID) != null,
            // enableParseMarkdown:
            //     ({String? groupID, String? userID, String? topicID}) => true,
            // enabledGroupTypesForMessageReadReceipt:
            //     ({String? groupID, String? userID, String? topicID}) => [
            //   GroupType.Work,
            //   GroupType.Public,
            //   GroupType.Meeting,
            //   GroupType.Community
            // ],
          ),
        ),
        componentBuilders: TencentCloudChatComponentBuilders(
          // groupProfileBuilder: TencentCloudChatGroupProfileBuilders(),
          messageBuilder: TencentCloudChatMessageBuilders(
            messageLayoutBuilder: (
                {required data, key, required methods, required widgets}) {
              bool isGroup =
                  TencentCloudChatUtils.checkString(data.groupID) != null;
              return TencentCloudChatPlusCacheMessageLayout(
                key: key,
                widgets: widgets,
                data: data,
                methods: methods,
                builder: (context, layout) {
                  if (!isGroup) return layout;
                  return Stack(
                    fit: StackFit.expand,
                    children: [
                      layout,
                      Positioned(
                        right: 0,
                        bottom: 0.3.sh,
                        child: ChatPmOwnerFloating(data.groupID!),
                      )
                    ],
                  );
                },
              );
            },
            messageNoChatBuilder: () => const TencentCloudChatMessageNoChat(),
            messageHeaderBuilder: (
                    {required data, key, required methods, required widgets}) =>
                ChatMessageHeaderWidget(
              key: key,
              widgets: widgets,
              data: data,
              methods: methods,
            ),
            messageRowMessageSenderNameBuilder: (
                {required data, key, required methods, required widgets}) {
              final senderId = data.message.sender?.maybeIntUserId;
              if (senderId == null) return const SizedBox.shrink();
              return ChatMessageSenderNameCell(
                groupID: data.groupID,
                senderName: data.messageSenderName,
                senderUserId: senderId,
                isSelf: data.message.isSelf ?? false,
              );
            },
            messageRowMessageSenderAvatarBuilder: (
                {required data, key, required methods, required widgets}) {
              return CircleImage.network(
                data.messageSenderAvatarURL,
                size: 40,
                onTap: () {
                  final userId = data.message.sender?.maybeIntUserId;
                  if (userId == null) return;
                  Get.toUserMainHome(userId);
                },
              );
            },
            messageItemBuilder: (
                {required data, key, required methods, required widgets}) {
              return TencentCloudChatPlusBuilders.getMessageItemBuilder(
                key: key,
                methods: methods,
                data: data,
              );
            },
            messageInputBuilder: (
                {required data, key, required methods, required widgets}) {
              return ChatMessageInputCell(
                key: key,
                data: data,
                methods: methods,
                widgets: widgets,
              );
            },
          ),
        ),
        componentEventHandlers: TencentCloudChatComponentEventHandlers(
          conversationEventHandlers: TencentCloudChatConversationEventHandlers(
              uiEventHandlers: TencentCloudChatConversationUIEventHandlers(
                  // onTapConversationItem: (
                  //     {required conversation,
                  //     required inDesktopMode,
                  //     required messageOptions}) async {
                  //   return true;
                  // },
                  )),
          // contactEventHandlers: TencentCloudChatContactEventHandlers(
          //   uiEventHandlers: TencentCloudChatContactUIEventHandlers(),
          // ),
          messageEventHandlers: TencentCloudChatMessageEventHandlers(
            uiEventHandlers: TencentCloudChatMessageUIEventHandlers(
                // onTapLink: ({required String link}) {
                //   return true;
                // },
                // onTapAvatar: (
                //     {groupID,
                //     required message,
                //     required tapDownDetails,
                //     topicID,
                //     userID}) async {
                //   return true;
                // },
                ),
          ),
        ),
      ),
      callbacks: TencentCloudChatCallbacks(
        onTencentCloudChatSDKEvent: TencentCloudChatV2TimSDKListener(
          onKickedOffline: () {},
          onUserStatusChanged: (userStatusList) {
            TencentCloudChatPlusUtils.onlineStatus
                .onUserStatusChanged(userStatusList);
          },
          onUserSigExpired: _onUserSigExpired,
          onConnectFailed: (code, error) {
            // call 中没找到连接性，用chat替代
            ChatCallStateCustom.instance.onConnectFailed();
          },
          onConnectSuccess: () {
            // call 中没找到连接性，用chat替代
            ChatCallStateCustom.instance.onConnectSuccess();
          },
          // onConnecting: () {
          // },
          onReceiveNewMessage: _handleRecvNewMessage,
        ),
        onTencentCloudChatSDKFailedCallback: _onChatSDKFailedCallback,
        onTencentCloudChatUIKitUserNotificationEvent:
            (TencentCloudChatComponentsEnum component,
                TencentCloudChatUserNotificationEvent event) {
          switch (event.eventCode) {
            default:
              TencentCloudChatDialog.showAdaptiveDialog(
                context: context,
                content: Text(event.text),
                actions: [
                  TextButton(
                    onPressed: () {
                      Get.back();
                    },
                    child: Text(tL10n.confirm),
                  ),
                ],
              );
          }
        },
      ),
      plugins: [
        // TencentCloudChatPluginItem(
        //   name: "textTranslate",
        //   pluginInstance: TencentCloudChatTextTranslate(
        //     onTranslateFailed: () {
        //       // ZLog.feature(data: "text_translate_failed");
        //     },
        //     onTranslateSuccess: (localCustomData) {
        //       // ZLog.feature(data: "text_translate_success");
        //     },
        //   ),
        // ),
        // TencentCloudChatPluginItem(
        //     name: "soundToText", pluginInstance: TencentCloudChatSoundToText()),
        // TencentCloudChatPluginItem(
        //   name: "messageReaction",
        //   pluginInstance: TencentCloudChatMessageReaction(
        //     // ignore: use_build_context_synchronously
        //     context: context,
        //   ),
        // ),
        // TencentCloudChatPluginItem(
        //   name: "sticker",
        //   initData: TencentCloudChatStickerInitData(
        //     userID: userID,
        //   ).toJson(),
        //   pluginInstance: TencentCloudChatStickerPlugin(
        //     context: Get.context!,
        //   ),
        // ),
      ],
    );
  }

  static void _handleRecvNewMessage(V2TimMessage message) async {
    if (message.sender == null) return;
    if (message.sender == TencentCloudChatPlusUtils.currentUser?.userID) {
      return;
    }
    if (GetPlatform.isAndroid) {
      ChatRingtoneAndVibration.ringNewMessage();
    }
  }

  static void _handleTencentPagePopOrReplace(
      {required String name, RouteSettings? settings}) {
    if (name == TencentCloudChatRouteNames.message) {
      final args = settings?.arguments;
      if (args != null && args is Map) {
        Map<String, Object?> argMap = args as Map<String, Object?>;
        final options = argMap['options'] as TencentCloudChatMessageOptions?;
        if (options != null) {
          ChatGroupMemberInfoCacheManager.delete(options.groupID);
        }
      }
    }
  }

  //https://www.tencentcloud.com/zh/document/product/1047/34348
  static final _chatSDKFailedHandler = {
    'sendMessage': {
      6032: (String? desc) => EasyToast.show('用户未注册'),
      120002: (String? desc) async {
        // 自定义的错误, 用户啥都没有了
        // 刷新用户信息
        EasyToast.show(desc ?? '');
        userService.serverSayCheckPrivateMessage.value = true;
        final ok = await userService.updateAll();
        if (!ok) return;
        userService.serverSayCheckPrivateMessage.value = false;
      }
    }
  };

  static void _onChatSDKFailedCallback(String apiName, int code, String? desc) {
    final handler = _chatSDKFailedHandler[apiName]?[code];
    handler?.call(desc);
  }

  static void _handleChatEventBus() {
    // ignore: unused_local_variable
    final basicSubs = TencentCloudChatPlusUtils.event.listenBasic((event) {
      switch (event.currentUpdatedFields) {
        case TencentCloudChatBasicDataKeys.selfInfo:
          _handleChatEventBusSelfInfo(event);
          final user = event.currentUser;
          if (user == null) return;
          return;
        case TencentCloudChatBasicDataKeys.hasInitialized:
          return;
        case TencentCloudChatBasicDataKeys.hasLoggedIn:
          if (event.hasLoggedIn) {
            if (!_startAppSent) {
              _startAppSent = true; // 不管结果
              Api.userStartApp();
            }
          }
          return;
      }
    });
    // 全局的，啥时候cancel?
    // basicSubs.cancel();
    // ignore: unused_local_variable
    final messageSubs = TencentCloudChatPlusUtils.event.listenMessage(
      (event) {
        int decCount = 0;
        event.messageProgressData.forEach((_, v) {
          if (!v.isSendComplete) return;
          if (TencentCloudChatUtils.checkString(v.message.groupID) != null) {
            return;
          }
          if (ChatFreePmCache.has(v.message.userID)) {
            return;
          }
          decCount++;
        });
        if (decCount == 0) return;

        userService.decPrivateChatNum(decCount); // 预扣
      },
      test: (event) =>
          event.currentUpdatedFields ==
          TencentCloudChatMessageDataKeys.sendMessageProgress,
    );
    //messageSubs.cancel();

    // ignore: unused_local_variable
    final converstaionSub = TencentCloudChatPlusUtils.event.listenConversation(
      (event) async {
        final userIDs = event.conversationList.map((e) => e.userID).toList();
        await TencentCloudChatPlusUtils.onlineStatus
            .subscribleAllIfNeed(userIDs);
      },
      test: (event) =>
          event.currentUpdatedFields ==
          TencentCloudChatConversationDataKeys.conversationList,
    );
    //converstaionSub.cancel();
  }

  static _handleChatEventBusSelfInfo(TencentCloudChatBasicData event) {
    final currentUser = event.currentUser;
    if (currentUser == null) {
      assert(false, '_handleChatEventBustSelfInfo SelfInfo null');
      return;
    }
    if (currentUser.userID!.intUserId != userService.user.userId) return;
    String? nickName;
    String? logo;
    if (currentUser.nickName != userService.user.nickName) {
      nickName = userService.user.nickName;
    }
    if (currentUser.faceUrl != userService.user.logo) {
      logo = userService.user.logo;
    }
    TencentCloudChatPlusUtils.common.setSelfInfo(V2TimUserFullInfo(
      nickName: nickName,
      faceUrl: logo,
    ));
  }

  static TRTCCloud? get trtcCloud => _trtcCloud;

  static Future<bool> _initTRTC() async {
    if (kIsWeb) return true;
    if (_trtcCloud != null) {
      TRTCCloud.destroySharedInstance();
      _trtcCloud = null;
    }
    _trtcCloud = await TRTCCloud.sharedInstance();
    _trtcCloud?.setLocalRenderParams(TRTCRenderParams());

    return true;
  }

  static Future<bool> _initPush(ChatUserSignResp resp) async {
    if (kIsWeb) return true;
    if (GetPlatform.isAndroid) return true; //TODO: 接好安卓之后去掉
    final result = await TencentCloudChatPush().registerPush(
      onNotificationClicked: _onNotificationClicked,
      //apns push service ID
      // apnsCertificateID: kDebugMode ? 15210 : 15212,
      apnsCertificateID: 15212,

      ///voip Id
      // apnsCertificateID: kDebugMode ? 15209 : 15208,
    );
    if (GetPlatform.isIOS) {
      const method = MethodChannel("com.method.wdz");
      method.invokeMethod("push_init_done");
    }

    logger.d('tencent push init ${result.code} ${result.errorMessage}');
    final success = result.code == 0;
    return success;
  }

  static void _onNotificationClicked(
      {required String ext, String? userID, String? groupID}) {
    logger
        .d("_onNotificationClicked: $ext, userID: $userID, groupID: $groupID");
    if (TencentCloudChatUtils.checkString(groupID) != null) {
      Get.toChatGroupMessage(groupID!);
    } else if (TencentCloudChatUtils.checkString(userID) != null) {
      final userId = userID!.maybeIntUserId;
      if (userId != null) {
        Get.toChatPrivateMessage(userId);
      }
    }
  }

  static Future<bool> _initCallKit() async {
    //
    TUICore.instance.registerService(
      TUICALLKIT_SERVICE_NAME,
      ChatCallService.instance,
    );
    //
    final user = Get.find<UserService>().user;
    // 打视频相关上报的Observer
    // ChatCallReportObserver.start(onUserSigExpired: _onUserSigExpired);
    // 自定义状态
    ChatCallReportObserver.instance.onUserSigExpired = _onUserSigExpired;
    ChatCallStateCustom.instance.observer =
        ChatCallReportObserver.instance.observer;
    TUICallKit.instance.setCallStateCustom(ChatCallStateCustom.instance);
    await TUICallKit.instance.setSelfInfo(user.nickName ?? '', user.logo ?? '');
    await TUICallKit.instance.enableFloatWindow(true);
    //await TUICallKit.instance.setCallingBell('');
    // await TUICallKit.instance.enableVirtualBackground(true);
    // ui
    TUICallKit.instance.setCommonBuilders(
      CallCommonBuilders(
        videoCallerWaitingViewBuilder: (
                {required handleHangup,
                required handleOpenBlurBackground,
                required handleOpenCloseCamera,
                required handleSwitchCamera}) =>
            ChatCallCallerWaitingFunctionCell(
          handleSwitchCamera: handleSwitchCamera,
          handleHangup: handleHangup,
          handleOpenCloseCamera: handleOpenCloseCamera,
          handleOpenBlurBackground: handleOpenBlurBackground,
        ),
        calleeWaitingViewBuilder: (
                {required handleAccept, required handleReject}) =>
            ChatCallCalleeWaitingFunctionCell(
          handleReject: handleReject,
          handleAccept: handleAccept,
        ),
        videoCallerAndCalleeAcceptedViewBuilder: (
                {required handleHangup,
                required handleOpenBlurBackground,
                required handleOpenCloseCamera,
                required handleSwitchAudioDevice,
                required handleSwitchCamera,
                required handleSwitchMic}) =>
            ChatCallAcceptedFunctionCell(
          handleSwitchMic: handleSwitchMic,
          handleSwitchAudioDevice: handleSwitchAudioDevice,
          handleOpenCloseCamera: handleOpenCloseCamera,
          handleHangup: handleHangup,
          handleOpenBlurBackground: handleOpenBlurBackground,
          handleSwitchCamera: handleSwitchCamera,
        ),
        floatWindowBuilder: (openFloatWindow) => InkWell(
          onTap: () => openFloatWindow(),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(0, 0, 12, 12),
            child: Image.asset(
              AppImagePath.chat_call_floating_button,
              width: 20,
              height: 20,
            ),
          ),
        ),
        individualUserWaitingUserAvatarBuilder: (avatar) {
          final role = TUICallKit.instance.state.selfUser.callRole;
          final stateCustom = ChatCallStateCustom.instance;
          if (role == TUICallRole.caller) {
            final tips =
                stateCustom.dialer?.relationInfo.dialerWaitingTips ?? '';
            return ChatCallCallerAvatarCell(avatar, tips: tips);
          } else if (role == TUICallRole.called) {
            final tipsFuture = stateCustom.receiver?.waitTipsFuture;
            return ChatCallCalleeAvatarCell(avatar, tipsFuture: tipsFuture);
          } else {
            return const SizedBox.shrink();
          }
        },
        individualUserWaitingDescBuilder: () => const ChatCallWaitingDescCell(),
      ),
    );
    return true;
  }

  static void _initMessageSoundUrl() {
    final cacheManager = defaultCustomCacheManager;
    TencentCloudChatMessageSoundUrl.init(
      tryAddToDownloadQueue: (message) {
        return !message.isServerSent;
      },
      getMessageOnlineUrl: (message, onlineUrl) async {
        if (!message.isServerSent) return null;
        final rawUrl = onlineUrl.soundElem?.url;
        if (TencentCloudChatUtils.checkString(rawUrl) == null) return null;
        final domain = Get.find<StorageService>().chatSoundDomain;
        if (domain == null) {
          // 尝试刷新
          Get.find<AppService>().refreshAudioCdnList();
          return null;
        }
        final url = Uri.tryParse(domain)?.resolve(rawUrl!).toString();
        if (url != null) {
          final cacheKey = message.soundCacheKey;
          if (cacheKey != null) {
            cacheManager
                .downloadFile(url, key: cacheKey)
                .then((_) {})
                .catchError((e) {
              logger.d('download sound fail $url $e');
            });
          }
        }
        return url;
      },
      getLocalUrl: (message) async {
        if (!message.isServerSent) return null;
        final cacheKey = message.soundCacheKey;
        if (cacheKey == null) return null;
        final info = await cacheManager.getFileFromCache(cacheKey);
        return info?.file.path;
      },
      hasLocalSound: (message) async {
        if (!message.isServerSent) return null;
        final cacheKey = message.soundCacheKey;
        if (cacheKey == null) return null;
        final info = await cacheManager.getFileFromCache(cacheKey);
        return info != null;
      },
    );
  }

  static void _registerAllMessageCustom() {
    TencentCloudChatPlusMessageCustom.register(
      MessageCustomBusinessId.sendRedEnvelope,
      decoder: (_) => MessageCustomSendRedEnvelope.fromJson(_),
      builder: ({required data, key, required message, required methods}) =>
          ChatSendRedEnvelopeMessageCell(
        data: data,
        methods: methods,
        key: key,
        message: message as MessageCustomSendRedEnvelope,
      ),
    );
    TencentCloudChatPlusMessageCustom.register(
      MessageCustomBusinessId.recvRedEnvelope,
      decoder: (_) => MessageCustomRecvRedEnvelope.fromJson(_),
      builder: ({required data, key, required message, required methods}) =>
          ChatRecvRedEnvelopeMessageCell(
        data: data,
        methods: methods,
        key: key,
        message: message as MessageCustomRecvRedEnvelope,
      ),
    );

    TencentCloudChatPlusMessageCustom.register(
      MessageCustomBusinessId.giveGift,
      decoder: (_) => MessageCustomGift.fromJson(_),
      builder: ({required data, key, required message, required methods}) =>
          ChatGiveGiftMessageCell(
        data: data,
        methods: methods,
        key: key,
        message: message as MessageCustomGift,
      ),
    );
  }
}
