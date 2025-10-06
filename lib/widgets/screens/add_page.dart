import 'package:flutter/material.dart';
import 'package:flutter_flowers_with_server/model/plant.dart';
import 'package:flutter_flowers_with_server/model/plant_form_state.dart';
import 'package:flutter_flowers_with_server/sockets/web_socket_service.dart';
import 'package:flutter_flowers_with_server/widgets/inputs/myForm.dart';
import 'package:flutter_flowers_with_server/widgets/header.dart';
import 'package:provider/provider.dart';

class AddPlantScreen extends StatefulWidget {
  const AddPlantScreen({
    super.key,
  });

  @override
  _AddPlantScreenState createState() => _AddPlantScreenState();
}

class _AddPlantScreenState extends State<AddPlantScreen> {
  Plant? existingPlant;
  bool isLoading = true; 

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadExistingPlant();
    });
  }

  Future<void> _loadExistingPlant() async {
    final String? id = ModalRoute.of(context)!.settings.arguments as String?;
    if (id != null) {
      setState(() {
        isLoading = true;
      });

      final plantProvider = Provider.of<WebSocketService>(context, listen: false);

      try {
        final plant = await plantProvider.findById(id);
        if (!mounted) return;
        setState(() {
          existingPlant = plant;
          isLoading = false; 
        });
      } catch (e) {
        if (!mounted) return;
        setState(() {
          isLoading = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('...Something went wrong')),
        );
      }
    } else {
      setState(() {
        isLoading = false;
      });
    }
  }

  void _handleSave(BuildContext context, PlantFormState plantFormState, Plant? existingPlant) async {
    final plantProvider = Provider.of<WebSocketService>(context, listen: false);
    try {
      if (existingPlant == null) {
        await plantProvider.insertFlower(plantFormState);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Plant added successfully!')),
        );
      } else {
        await plantProvider.updateFlower(new Plant(id:existingPlant.id!, name: plantFormState.name, botanicalName: plantFormState.botanicalName, plantType: plantFormState.plantType, bloomTime: plantFormState.bloomTime, meaning: plantFormState.meaning)
         
        );
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Plant updated successfully!')),
        );
      }

    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error saving plant: $e')),
      );
    }
     Future.delayed(const Duration(seconds: 2), () {
        Navigator.pop(context);
      });
  }

  @override
  Widget build(BuildContext context) {
    final headerText = existingPlant == null ? "Add Plant" : "Update Plant";
    final headerSubText = existingPlant == null
        ? "Fill in the details of the new plant"
        : "Edit the details of the plant";

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Column(
        children: [
          Header(title: headerText, description: headerSubText),
          const SizedBox(height: 10),
          if (isLoading)
            const Expanded(child: Center(child: CircularProgressIndicator())) 
          else
            Expanded(
              child: PlantForm(
                onSave: (plantFormState) => _handleSave(context, plantFormState, existingPlant),
                existingPlant: existingPlant,
              ),
            ),
        ],
      ),
    );
  }
}