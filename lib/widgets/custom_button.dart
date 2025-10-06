import 'package:flutter/material.dart';
import 'package:flutter_flowers_with_server/widgets/texts/medium_text_20.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Color customColor;
  final bool enabled;
  final EdgeInsetsGeometry padding;
  final BorderSide border;
  final double width;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    required this.customColor,
    this.enabled = true,
    this.padding = const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
    this.border = const BorderSide(color: Colors.black, width: 1),
    this.width = 119,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        width: width,
        child: ElevatedButton(
            onPressed: enabled ? onPressed : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: customColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              padding: padding,
              side: border,
            ),
            child: MediumText20(text: text, colorText: Colors.white)));
  }
}
