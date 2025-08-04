import 'chat_call_base_event.dart';

final class ChatCallRelationDenyEvent extends ChatCallBaseEvent {
  int reasonType;
  String reasonTypeDesc;
  ChatCallRelationDenyEvent(this.reasonType, this.reasonTypeDesc);
}
