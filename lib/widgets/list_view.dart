import 'package:flutter/material.dart';
import 'package:flutter_flowers_with_server/widgets/card.dart';
import 'delete_plant_dialog.dart'; 
import '../model/plant.dart'; 

class PlantListView extends StatefulWidget {
  final List<Plant> plants;
  final bool isLoading;
  final Function(String) onDeletePlant;
  final Function(String) onEditPlant;

  const PlantListView({
    super.key,
    required this.plants,
    required this.isLoading,
    required this.onDeletePlant,
    required this.onEditPlant,
  });

  @override
  State<PlantListView> createState() => _PlantListViewState();
}

class _PlantListViewState extends State<PlantListView> {
  bool showDialog = false;
  Plant? plantToDelete;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Center(
          child: ListView.separated(
            itemCount: widget.plants.length,
            itemBuilder: (context, index) {
              final plant = widget.plants[index];
              return CardComponent(
                plant: plant,
                onEditPlant: widget.onEditPlant,
                onDeletePlant: () {
                  setState(() {
                    plantToDelete = plant;
                    showDialog = true;
                  });
                },
              );
            },
            separatorBuilder: (context, index) {
              return const SizedBox(height: 30);
            },
          ),
        ),
        if (showDialog && plantToDelete != null)
          DeleteDialogPlant(
            showDialog: showDialog,
            plantToDelete: plantToDelete,
            onDeleteConfirmed: (id) {
              widget.onDeletePlant(id);
              setState(() {
                showDialog = false;
              });
            },
            onDismiss: () {
              setState(() {
                showDialog = false;
              });
            },
          ),
      ],
    );
  }
}
