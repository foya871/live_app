import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../assets/styles.dart';
import '../../../utils/color.dart';
import '../../../utils/enum.dart';

class ChatFansTickcetTypeFlag extends StatelessWidget {
  final FansTicketType ticketType;
  const ChatFansTickcetTypeFlag(this.ticketType, {super.key});
  @override
  Widget build(BuildContext context) => Container(
        decoration: BoxDecoration(
          color: const Color(0xfff054ca),
          borderRadius: Styles.borderRadius.all(4.w),
        ),
        padding: EdgeInsets.symmetric(horizontal: 7.w),
        height: 17.w,
        alignment: Alignment.center,
        child: Text(
          FansTicketTypeEnum.ticketName(ticketType),
          style: TextStyle(color: COLOR.white, fontSize: 12.w),
        ),
      );
}
