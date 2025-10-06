import 'package:flutter/material.dart';
import 'package:flutter_flowers_with_server/model/plant.dart';
import 'package:flutter_flowers_with_server/model/plant_form_state.dart';
import 'package:flutter_flowers_with_server/model/plant_type.dart';
import 'package:flutter_flowers_with_server/model/bloom_time.dart';
import 'package:flutter_flowers_with_server/utils/validators.dart';
import 'package:flutter_flowers_with_server/widgets/custom_button.dart';
import 'package:flutter_flowers_with_server/widgets/inputs/bloom_time_dropdown.dart';
import 'package:flutter_flowers_with_server/widgets/inputs/cutom_text_field.dart';
import 'package:flutter_flowers_with_server/widgets/inputs/text_area.dart';
import 'package:flutter_flowers_with_server/widgets/inputs/type_dropdown.dart';

class PlantForm extends StatefulWidget {
  const PlantForm({
    super.key,
    this.existingPlant,
    required this.onSave, 
  });

  final Plant? existingPlant;
  final void Function(PlantFormState) onSave; 

  @override
  State<PlantForm> createState() => _PlantFormState();
}

class _PlantFormState extends State<PlantForm> {
  late PlantFormState _plantFormState;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  void _onSubmit() {
    print("form state:");
    print(_plantFormState);
    if (_formKey.currentState?.validate() ?? false) {
      _formKey.currentState?.save();
      widget.onSave(_plantFormState); 
    } else {
      print("Wrong form");
    }
  }

  @override
  void initState() {
    super.initState();
    print("existing plant");
    print(widget.existingPlant);
    _plantFormState = PlantFormState(
      name: widget.existingPlant?.name ?? '',
      botanicalName: widget.existingPlant?.botanicalName ?? '',
      plantType: widget.existingPlant?.plantType ?? PlantType.annuals,
      bloomTime: widget.existingPlant?.bloomTime ?? BloomTime.spring,
      meaning: widget.existingPlant?.meaning ?? '',
    );
  }

  @override
  Widget build(BuildContext context) {
    print("rebuilding the form");
    print(widget.existingPlant.toString());
    print(widget.onSave);
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            CustomTextField(
              validator: PlantValidator.validateName,
              placeholder: "Enter plant's common name...",
              labelText: "PLANT NAME",
              value: _plantFormState.name,
              onSaved: (value) {
                _plantFormState = _plantFormState.copyWith(name: value);
              },
            ),
            CustomTextField(
              placeholder: "Enter botanical name...",
              validator: PlantValidator.validateBotanicalName,
              labelText: "BOTANICAL NAME",
              value: _plantFormState.botanicalName,
              onSaved: (value) {
                _plantFormState =
                    _plantFormState.copyWith(botanicalName: value);
              },
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: PlantTypeDropDown(
                    value: _plantFormState.plantType,
                    onChanged: (value) {
                      _plantFormState =
                          _plantFormState.copyWith(plantType: value);
                    },
                  ),
                ),
                const SizedBox(width: 30),
                Expanded(
                  child: BloomTimeropDown(
                    value: _plantFormState.bloomTime,
                    onChanged: (value) {
                      _plantFormState =
                          _plantFormState.copyWith(bloomTime: value);
                    },
                  ),
                ),
              ],
            ),
            TextArea(
              validator: PlantValidator.validateMeaning,
              value: _plantFormState.meaning,
              onSaved: (value) {
                _plantFormState = _plantFormState.copyWith(meaning: value);
              },
            ),
            CustomButton(
              onPressed: _onSubmit,
              text: widget.existingPlant == null ? "ADD" : "SAVE",
              customColor: Colors.black,
            ),
          ],
        ),
      ),
    );
  }
}
