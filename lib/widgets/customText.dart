import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  final String text;
  final double fontsize;
  final Color color;
  final Alignment alignment;
  final int? maxLine;
  final double height;
  CustomText({
    super.key,
    this.text = "",
    this.fontsize = 16,
    this.color = Colors.black,
    this.alignment = Alignment.topLeft,
    this.maxLine,
    this.height = 1,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: alignment,
      child: Text(
        text,
        style: TextStyle(color: color, height: height, fontSize: fontsize),
        maxLines: maxLine,
      ),
    );
  }
}
