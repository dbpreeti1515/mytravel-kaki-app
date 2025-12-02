import 'dart:math' as math;
import 'package:flutter/services.dart';

class DateInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    var text = newValue.text;

    // Remove all non-digits
    text = text.replaceAll(RegExp(r'[^0-9]'), '');

    // Auto-insert slashes
    if (text.length >= 3 && text.length <= 4) {
      text = '${text.substring(0, 2)}/${text.substring(2)}';
    } else if (text.length > 4) {
      text =
          '${text.substring(0, 2)}/${text.substring(2, 4)}/${text.substring(4, math.min(8, text.length))}';
    }

    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}

String? convertDOBToBackendFormat(String dob) {
  // dob comes in DD/MM/YYYY format
  final reg = RegExp(r'^\d{2}/\d{2}/\d{4}$');
  if (!reg.hasMatch(dob)) return null;

  final parts = dob.split('/');
  final day = parts[0];
  final month = parts[1];
  final year = parts[2];

  // Return YYYY/MM/DD
  return "$year/$month/$day";
}
