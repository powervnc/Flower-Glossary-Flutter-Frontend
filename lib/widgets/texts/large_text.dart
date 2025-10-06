import 'package:flutter/material.dart';
import 'package:flutter_flowers_with_server/widgets/texts/custom_text.dart'; 

class LargeText extends StatelessWidget {
  final String text;
  final Color colorText;

  const LargeText({
    super.key,
    required this.text,
    this.colorText = Colors.black, 
  });

  @override
  Widget build(BuildContext context) {
    return CustomText(
      text: text,
      colorText: colorText,
      fontSize: 28
    );
  }
}
