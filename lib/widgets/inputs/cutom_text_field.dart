import 'package:flutter/material.dart';
import 'package:flutter_flowers_with_server/utils/colors.dart';
import 'package:flutter_flowers_with_server/widgets/texts/medium_text_20.dart';


class CustomTextField extends StatelessWidget {
  final String placeholder;
  final String labelText;
  final String value;
  final void Function(String?) onSaved;
  final String? Function(String?) validator;

  const CustomTextField({
    super.key,
    required this.validator,
    this.placeholder = 'placeholder',
    this.labelText = 'label',
    this.value = 'value',
    required this.onSaved,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MediumText20(text: labelText),
        const SizedBox(height: 5.0),
        SizedBox(
          height: 58,
          child: TextFormField(
            initialValue: value, 
            onSaved: onSaved,
            validator: validator,
            decoration: InputDecoration(
              hintText: placeholder,
              hintStyle: const TextStyle(fontSize: 13),
              focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: Colors.grey),
                borderRadius: BorderRadius.circular(10.0),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: Colors.grey),
                borderRadius: BorderRadius.circular(10.0),
              ),
              filled: true,
              fillColor: lightPink,
            ),
          ),
        ),
      ],
    );
  }
}
