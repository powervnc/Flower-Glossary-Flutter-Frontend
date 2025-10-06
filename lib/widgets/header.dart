import 'package:flutter/material.dart';
import 'package:flutter_flowers_with_server/widgets/texts/large_text.dart';
import 'package:flutter_flowers_with_server/widgets/texts/small_text.dart';
import '../utils/colors.dart';
class Header extends StatelessWidget {
  final String title;
  final String description;

  const Header({super.key, required this.title, required this.description});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: lightPink,
      width: double.infinity, 
      height: 100.0,
      padding: const EdgeInsets.only(top: 10.0, left: 18.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LargeText(text: title),
          const SizedBox(height: 2.0),
          SmallText(text: description),
          const SizedBox(height: 2.0),
          
        ],
      ),
    );
  }
}