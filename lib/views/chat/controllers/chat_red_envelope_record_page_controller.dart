import '../../../components/base_refresh/base_refresh_data_keeper.dart';
import '../../../components/base_refresh/base_refresh_tab_controller.dart';
import '../../../components/base_refresh/base_refresh_tab_key.dart';
import '../../../http/api/api.dart';
import '../../../model/chat/chat_models.dart';

const _useObs = true;
const _reqTypeSend = 1;
const _reqTypeRecv = 2;

class _DataKeeper
    extends BaseRefreshDataKeeperWithERController<RedEnvelopeModel> {
  final int type;
  String? _lastId;

  _DataKeeper({required this.type});

  @override
  bool get useObs => _useObs;

  @override
  Future<List<RedEnvelopeModel>?> dataFetcher(int page,
      {required bool isRefresh}) async {
    if (isRefresh) _lastId = null;
    final resp = await Api.getChatRedEnvelopeRecords(
      lastId: _lastId,
      type: type,
    );
    _lastId = resp?.lastOrNull?.id;
    return resp;
  }

  @override
  bool noMoreChecker(List<RedEnvelopeModel> resp) => resp.isEmpty;
}

class ChatRedEnvelopeRecordPageController
    extends BaseRefreshDefaultTabController {
  final tabs = ['我发出的', '我收到的'];
  final tabIndexSend = 0;
  final tabIndexRecv = 1;

  @override
  BaseRefreshDataKeeperWithERController initDataKeeper(
      BaseRefreshTabKey tabKey) {
    final key = tabKey as BaseRefreshTabIndexKey;
    final type = key.index == tabIndexSend ? _reqTypeSend : _reqTypeRecv;
    return _DataKeeper(type: type);
  }
}
