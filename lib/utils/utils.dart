import 'dart:developer';
import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart' hide TextDirection;

class Utils {
  // Singleton
  static final Utils _instance = Utils._internal();
  factory Utils() => _instance;
  Utils._internal();

  // Calculate the height of the line based on the text
  static double calculateDottedLineHeight(
    BuildContext context,
    String startAddress,
  ) {
    //print('startAddress: $startAddress');

    final height = MediaQuery.sizeOf(context).height;

    // -- Calculate the height of the text
    final startAddressTextPainter = TextPainter(
      text: TextSpan(
        text: startAddress,
        style: GoogleFonts.lato(),
      ),
      textDirection: TextDirection.ltr,
      maxLines: 8,
    )..layout(maxWidth: 280);

    // final endAddressTextPainter = TextPainter(
    //   text: TextSpan(
    //     text: endAddress,
    //     style: GoogleFonts.lato(),
    //   ),
    //   textDirection: TextDirection.ltr,
    //   maxLines: 8,
    // )..layout(maxWidth: 280); // Adjust the width if necessary

    double totalHeight = startAddressTextPainter.height + height * 0.005;
    return totalHeight;
  }

  // Calculate the height of the line based on the text
  static double calculateLineHeight(BuildContext context, String startAddress) {
    // final height = MediaQuery.sizeOf(context).height;

    // -- Calculate the height of the text
    final startAddressTextPainter = TextPainter(
      text: TextSpan(
        text: startAddress,
        style: GoogleFonts.lato(
            // fontSize: AppSizer.fontSize12,
            ),
      ),
      textDirection: TextDirection.ltr,
      maxLines: 8,
    )..layout(maxWidth: 280);

    double totalHeight = startAddressTextPainter.height;
    return totalHeight;
  }

  // -- Datetime to 5.00 PM/AM
  static String formatTime(String dateTimeString) {
    try {
      final dateTime = DateTime.parse(dateTimeString);
      final formattedTime = DateFormat('h:mm a').format(dateTime);
      return formattedTime;
    } catch (e) {
      return '';
    }
  }

  // -- String DateTime to Tue 25 June
  static String formatDateToDayMonth(String dateTimeString) {
    try {
      final dateTime = DateTime.parse(dateTimeString);
      final formattedDate = DateFormat('EEE d MMMM').format(dateTime);
      return formattedDate;
    } catch (e) {
      return '';
    }
  }

  // -- Calculate duration between start and end date-time and return in the format 1h59m
  static String calculateTotalTimeDuration(
      String startDateTimeString, String endDateTimeString) {
    try {
      final startDateTime = DateTime.parse(startDateTimeString);
      final endDateTime = DateTime.parse(endDateTimeString);

      final duration = endDateTime.difference(startDateTime);

      final hours = duration.inHours;
      final minutes = duration.inMinutes % 60;

      return '${hours}h${minutes}m';
    } catch (e) {
      return '';
    }
  }

  static void onErrorHandler(Object? error, StackTrace stackTrace) {
    log("$error $stackTrace");
  }
}
