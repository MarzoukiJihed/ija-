import 'package:flutter/material.dart';

class StyledAsteriskText extends StatelessWidget {
  final String text;
  final TextStyle? normalStyle;
  final TextStyle? boldStyle;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;

  const StyledAsteriskText({
    super.key,
    required this.text,
    this.normalStyle,
    this.boldStyle,
    this.textAlign,
    this.maxLines,
    this.overflow,
  });

  TextSpan _formatText(String text, TextStyle? normal, TextStyle? bold) {
    final spans = <TextSpan>[];
    final regex = RegExp(r'\*(.*?)\*');
    int currentIndex = 0;

    for (final match in regex.allMatches(text)) {
      if (match.start > currentIndex) {
        spans.add(TextSpan(
          text: text.substring(currentIndex, match.start),
          style: normal,
        ));
      }

      spans.add(TextSpan(
        text: match.group(1),
        style: bold,
      ));

      currentIndex = match.end;
    }

    if (currentIndex < text.length) {
      spans.add(TextSpan(
        text: text.substring(currentIndex),
        style: normal,
      ));
    }

    return TextSpan(children: spans);
  }

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      _formatText(text, normalStyle, boldStyle),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}
