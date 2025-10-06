import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomText extends StatelessWidget {
  final String text;
  final Color colorText;
  final double fontSize;
  final String? fontFamily;

  const CustomText({
    super.key,
    required this.text,
    required this.colorText,
    required this.fontSize,
    this.fontFamily, 
  });

  @override
  Widget build(BuildContext context) {
    final String fontToUse = fontFamily ?? 'Rye';

    return Text(
      text,
      style: GoogleFonts.getFont(
        fontToUse,
        color: colorText,
        fontSize: fontSize,
      ),
      maxLines: 5,
      overflow: TextOverflow.ellipsis, 
    );
  }
}
