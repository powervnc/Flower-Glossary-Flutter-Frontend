import 'package:flutter/material.dart';
import 'package:flutter_flowers_with_server/model/plant.dart';
import 'package:flutter_flowers_with_server/model/bloom_time.dart';
import 'package:flutter_flowers_with_server/model/plant_type.dart';
import 'package:flutter_flowers_with_server/widgets/texts/medium_text_24.dart';
import 'package:flutter_flowers_with_server/widgets/texts/medium_text_20.dart';
import '../widgets/texts/small_text.dart';
import './custom_button.dart';
import '../utils/colors.dart';

class CardComponent extends StatefulWidget {
  final Plant plant;
  final VoidCallback onDeletePlant;
  final Function(String) onEditPlant;

  const CardComponent({
    super.key,
    required this.plant,
    required this.onDeletePlant,
    required this.onEditPlant,
  });

  @override
  State<CardComponent> createState() => _CardComponentState();
}

class _CardComponentState extends State<CardComponent> {
  bool enabledButtons=true;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Center(
            child: Container(
              width: 380,
              height: 260,
              decoration: BoxDecoration(
                color: lightPurple,
                borderRadius: BorderRadius.circular(20),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  MediumText24(text: widget.plant.name, colorText: Colors.white),
                  const SizedBox(height: 1),
                  SmallText(text: widget.plant.botanicalName, colorText: Colors.white),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      MediumText20(text: widget.plant.plantType.asString().toUpperCase(), colorText: Colors.white),
                      MediumText20(text: widget.plant.bloomTime.asString().toUpperCase(), colorText: Colors.white),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: SmallText(text: widget.plant.meaning.toUpperCase(), colorText: Colors.white),
                  ),
                  const SizedBox(height: 55),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomButton(
                        text: "DELETE",
                        onPressed: widget.onDeletePlant,
                        enabled: enabledButtons,
                        customColor: lightPink,
                      ),
                      
                      CustomButton(
                        text: "EDIT",
                        onPressed: () {
                        widget.onEditPlant(widget.plant.id);
                      },
                        customColor: Colors.black,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

        
      ],
    );
  }
}
