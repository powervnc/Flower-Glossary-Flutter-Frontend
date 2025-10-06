import 'package:flutter/material.dart';
import 'package:flutter_flowers_with_server/utils/colors.dart';
import 'package:flutter_flowers_with_server/widgets/texts/medium_text_20.dart';

class TextArea extends StatelessWidget {
  final String value;
  final FormFieldValidator<String>? validator;
  final FormFieldSetter<String>? onSaved;

  const TextArea({
    super.key,
    required this.value,
    this.validator,
    this.onSaved,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const MediumText20(text: "MEANING"),
        const SizedBox(height: 10),
        
        TextFormField(
          initialValue: value, 
          validator: validator, 
          onSaved: onSaved, 
          textAlign: TextAlign.center,
          decoration: InputDecoration(
            hintText: "Value..",
            hintStyle: const TextStyle(
              color: Colors.black,
              fontSize: 13.0,
            ),
            contentPadding: const EdgeInsets.symmetric(vertical: 16.0),
            filled: true,
            fillColor: pink, 
            border: InputBorder.none, 
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: BorderSide(color: Colors.grey, width: 2.0),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: BorderSide(color: Colors.grey, width: 2.0),
            ),
          ),
          style: const TextStyle(fontSize: 13.0, color: Colors.black),
          maxLines: null, 
        ),
      ],
    );
  }
}
