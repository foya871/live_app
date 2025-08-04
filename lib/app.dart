import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:tencent_calls_uikit/tencent_calls_uikit.dart';
import 'package:tencent_cloud_chat_common/router/tencent_cloud_chat_route_names.dart';
import 'package:tencent_cloud_chat_intl/localizations/tencent_cloud_chat_localizations.dart';
import 'package:tencent_cloud_chat_plus/tencent_cloud_chat_plus.dart';

import 'assets/app_color.dart';
import 'assets/styles.dart';
import 'routes/pages.dart';
import 'routes/routes.dart';
import 'services/user_service.dart';
import 'utils/logger.dart';
import 'views/main/controllers/main_controller.dart';

class MainApp extends StatelessWidget {
  static final customNavigatorObserver = CustomNavigatorObserver();
  static final routeObserver = RouteObserver<PageRoute>();

  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    ///入口路由
    const entranceRoute = Routes.launch;
    const defaultTextStyle = TextStyle(color: AppColor.primaryText);

    return ScreenUtilInit(
      designSize: const Size(360, 690),
      child: GetMaterialApp(
        themeMode: ThemeMode.light, //ThemeMode.system
        theme: ThemeData(
          primaryColor: Colors.white,
          scaffoldBackgroundColor: AppColor.scaffoldBg,
          textTheme: const TextTheme(
            displayLarge: defaultTextStyle,
            displayMedium: defaultTextStyle,
            displaySmall: defaultTextStyle,
            headlineLarge: defaultTextStyle,
            headlineMedium: defaultTextStyle,
            headlineSmall: defaultTextStyle,
            titleLarge: defaultTextStyle,
            titleMedium: defaultTextStyle,
            titleSmall: defaultTextStyle,
            bodyLarge: defaultTextStyle,
            bodyMedium: defaultTextStyle,
            bodySmall: defaultTextStyle,
            labelLarge: defaultTextStyle,
            labelMedium: defaultTextStyle,
            labelSmall: defaultTextStyle,
          ),
          appBarTheme: AppBarTheme(
            centerTitle: true,
            scrolledUnderElevation: 0.0,
            backgroundColor: AppColor.scaffoldBg,
            titleTextStyle: const TextStyle(
              fontSize: 18,
              color: AppColor.black,
              fontWeight: FontWeight.w500,
            ),
            elevation: 0,
            iconTheme: const IconThemeData(color: AppColor.black),
            surfaceTintColor: AppColor.hexColor('#ffffff'),
            actionsIconTheme:
                IconThemeData(color: Styles.color.appBarIconColor),
            toolbarTextStyle: TextStyle(color: Styles.color.primaryText),
          ),
          textSelectionTheme: const TextSelectionThemeData(
            cursorColor: AppColor.color_27d4d0,
            selectionColor: AppColor.color_27d4d0,
            selectionHandleColor: AppColor.color_27d4d0,
          ),
          sliderTheme: const SliderThemeData(
            trackHeight: 6,
            disabledActiveTrackColor: AppColor.color_393939,
            disabledInactiveTrackColor: AppColor.color_393939,
            disabledThumbColor: AppColor.white,
            thumbColor: AppColor.white,
            disabledSecondaryActiveTrackColor: AppColor.color_393939,
            inactiveTrackColor: AppColor.color_393939,
            activeTickMarkColor: AppColor.color_B93FFF,
            activeTrackColor: AppColor.color_B93FFF,
          ),
        ),
        initialRoute: entranceRoute,
        getPages: Pages.pages,
        navigatorObservers: [
          customNavigatorObserver,
          routeObserver,
          TUICallKit.navigatorObserver,
          TencentCloudChatPlusNavigatorObserver.instance,
        ],
        // TUI
        localizationsDelegates: const [
          ...TencentCloudChatLocalizations.localizationsDelegates,
        ],
        supportedLocales: const [
          Locale('zh'),
          // ...TencentCloudChatLocalizations.supportedLocales,
        ],
        builder: (context, child) {
          return FlutterSmartDialog(child: child);
        },
      ),
    );
  }
}

class CustomNavigatorObserver extends NavigatorObserver {
  final List<Route> _stack = [];

  static bool tencentRouteTester(Route route, {String? name}) {
    final pageName =
        TencentCloudChatPlusNavigatorObserver.getTencentPageName(route);
    if (pageName == null) return false;
    if (name == null) return true;
    return pageName == name;
  }

  static bool tencentMessageRouteTester(Route route) =>
      tencentRouteTester(route, name: TencentCloudChatRouteNames.message);

  bool popUntilIfNotTencentMessage() {
    if (!hasRoute(tencentMessageRouteTester)) {
      return false;
    }
    // pop到message
    Get.until(tencentMessageRouteTester);
    // 把message也pop了
    Get.back();
    return true;
  }

  bool hasRoute(bool Function(Route route) test) {
    return findRoutes(test).isNotEmpty;
  }

  List<Route> findRoutes(bool Function(Route route) test) {
    return _stack.where(test).toList();
  }

  @override
  void didPush(Route route, Route? previousRoute) {
    super.didPush(route, previousRoute);
    _stack.add(route);
  }

  @override
  void didReplace({Route? newRoute, Route? oldRoute}) {
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
    if (oldRoute != null) {
      _stack.remove(oldRoute);
    }
    if (newRoute != null) {
      _stack.add(newRoute);
    }
  }

  @override
  void didPop(Route route, Route? previousRoute) {
    super.didPop(route, previousRoute);
    _stack.remove(route);

    MainController? mainvc;
    try {
      // web页面刷新会丢失MainController
      mainvc = Get.find<MainController>();
    } catch (e) {
      logger.i(
          'didPop route:${route.settings.name},prev:${previousRoute?.settings.name}, $e');
    }

    final index = mainvc?.currentIndex.value;
    if (index == MainController.mine &&
        previousRoute != null &&
        (previousRoute.settings.name ?? '').startsWith(Routes.main)) {
      Get.find<UserService>().updateAll();
    }
  }
}
