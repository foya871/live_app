import 'package:flutter/services.dart';

class AmountTextInputFormatter extends TextInputFormatter {
  final int? maxIntegerLength;
  final int? maxDecimalLength;
  final bool isAllowDecimal;

  /// [maxIntegerLength] 限定整数的最大位数，为 null 时不限
  /// [maxDecimalLength] 限定小数的最大位数，为 null 时不限
  /// [isAllowDecimal] 是否允许输入小数，默认为 true
  AmountTextInputFormatter({
    this.maxIntegerLength,
    this.maxDecimalLength,
    this.isAllowDecimal = true,
  });

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    String value = newValue.text.trim(); // 去掉前后空格
    int selectionIndex = newValue.selection.end;

    // 如果输入为空，直接返回
    if (value.isEmpty) {
      return newValue;
    }

    // 检查是否允许小数
    if (!isAllowDecimal && (value.contains('.') || !_isValidNumber(value))) {
      return oldValue;
    }

    // 处理小数输入
    if (isAllowDecimal) {
      if (value == '.') {
        value = '0.';
        selectionIndex++;
      } else if (!_isValidNumber(value)) {
        return oldValue;
      }

      if (value.contains('.')) {
        final parts = value.split('.');
        final beforePoint = parts[0];
        final afterPoint = parts[1];

        // 处理小数点前的内容
        if (beforePoint.isEmpty) {
          value = '0.$afterPoint';
          selectionIndex++;
        } else if (maxIntegerLength != null &&
            beforePoint.length > maxIntegerLength!) {
          return oldValue;
        }

        // 处理小数点后的内容
        if (maxDecimalLength != null && afterPoint.length > maxDecimalLength!) {
          return oldValue;
        }
      } else if (maxIntegerLength != null && value.length > maxIntegerLength!) {
        return oldValue;
      }
    } else if (maxIntegerLength != null && value.length > maxIntegerLength!) {
      return oldValue;
    }

    return TextEditingValue(
      text: value,
      selection: TextSelection.collapsed(offset: selectionIndex),
    );
  }

  /// 检查输入是否为有效数字
  bool _isValidNumber(String value) {
    return double.tryParse(value) != null;
  }
}
