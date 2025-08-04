/*
 * @Author: wangdazhuang
 * @Date: 2024-09-23 14:09:31
 * @LastEditTime: 2024-10-16 22:51:20
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /live_app/lib/src/http/api/api_sys.dart
 */
part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiSys on _Api {
  /// 系统消息
  Future<List<SystemNoticeModel>> fetchSystemNotice(
      {required int page, required int pageSize}) async {
    try {
      final resp = await httpInstance.get<SystemNoticeModel>(
        url: 'information/sys/notice',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: SystemNoticeModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  ///清除通知
  Future<bool> clearSystemNotice() async {
    try {
      await httpInstance.post(url: 'information/cleanNotice');
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<String> getNewCustomerService(String domain, String deviceId) async {
    try {
      final response = await httpInstance.get(
        url: '${domain}news/customer/sign/tourists',
        queryMap: {
          'deviceId': deviceId,
        },
        complete: ServiceModel.fromJson,
      );
      if (response != null) {
        ServiceModel serviceModel = response;
        return serviceModel.signUrl ?? "";
      }
      return "";
    } catch (e) {
      return "";
    }
  }

  Future<ProvincesCityModel?> getProvincesCityData() async {
    try {
      final response = await httpInstance.get(
        url: 'region/regionList',
        complete: ProvincesCityModel.fromJson,
      );
      return response;
    } catch (e) {
      return null;
    }
  }

  Future<bool> sendJsonLog(Object log) {
    try {
      final s = jsonEncode(log);
      return sendLog(s);
    } catch (e) {
      return Future.value(false);
    }
  }

  Future<bool> sendLog(String s) async {
    if (s.isEmpty) return false;
    try {
      await httpInstance.post(
        url: 'sys/mtErrorLog',
        body: {'logInfo': s},
      );
      return true;
    } catch (e) {
      return false;
    }
  }
}
