import 'package:flutter/material.dart';
import 'package:flutter_flowers_with_server/model/plant_type.dart';
import 'package:flutter_flowers_with_server/widgets/texts/small_text.dart';

class PlantTypeDropDown extends StatelessWidget {
  const PlantTypeDropDown(
      {super.key, required this.onChanged, required this.value});

  final void Function(dynamic) onChanged;
  final PlantType value;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 165,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SmallText(text: 'plant type'.toUpperCase()),
          const SizedBox(height: 2),
          DropdownButtonFormField(
              decoration: InputDecoration(
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.grey),
                  borderRadius: BorderRadius.circular(10),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: const BorderSide(
                    color: Colors.grey,
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              value: value,
              items: PlantType.values.map((h) {
                return DropdownMenuItem(
                  value: h,
                  child: SmallText(text: h.name),
                );
              }).toList(),
              onChanged: onChanged),
        ],
      ),
    );
  }
}
