import 'package:flutter/material.dart';

class TextView extends StatelessWidget {
  final String text;
  final double? fontSize;
  final Color? color;
  final String? fontFamily;
  final FontWeight? fontWeight;
  final FontStyle? fontStyle;
  final TextAlign? textAlign;
  final TextOverflow? overflow;
  final int? maxLines;
  final Color? backgroundColor;
  final EdgeInsets? padding;
  final BorderRadius? borderRadius;
  final Border? border;

  const TextView({
    Key? key,
    required this.text,
    this.fontSize = 14,
    this.color = const Color(0xff80BCBD),
    this.fontFamily,
    this.fontWeight,
    this.fontStyle= FontStyle.normal,
    this.textAlign,
    this.overflow = TextOverflow.ellipsis,
    this.maxLines,
    this.backgroundColor,
    this.padding = const EdgeInsets.all(8.0),
    this.borderRadius,
    this.border,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: backgroundColor ?? Colors.transparent,
        borderRadius: borderRadius ?? BorderRadius.circular(8.0),
        border: border,
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: fontSize ?? 16.0,
          color: color ?? const Color(0xffF9F7C9),
          fontFamily: fontFamily,
          fontWeight: fontWeight ?? FontWeight.normal,
          fontStyle: fontStyle,
          letterSpacing: 0.5
        ),
        textAlign: textAlign ?? TextAlign.left,
        overflow: overflow,
        maxLines: maxLines,
      ),
    );
  }
}