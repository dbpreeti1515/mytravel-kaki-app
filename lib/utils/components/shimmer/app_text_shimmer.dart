
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

/// A method to show shimmer effect in place of text on few words
  ///
  /// [text] is the text on which you want to show shimmer effect
  /// [width] is the width of the shimmer effect
  /// [height] is the height of the shimmer effect
  /// [color] is the color of the shimmer effect
   Widget showShimmerOnText(

       {
    double width = 180,
    double height = 30,
    Color color = Colors.grey,
  }) {
     String text = "A dummy text";
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(10),
            bottomRight: Radius.circular(10),
          ),
        ),
      ),
    );
  }

