import 'package:flutter/material.dart';
import 'package:flutter_flowers_with_server/model/plant.dart';
import 'package:flutter_flowers_with_server/utils/colors.dart';
import './custom_button.dart';

class DeleteDialogPlant extends StatelessWidget {
  final bool showDialog;
  final Function(String) onDeleteConfirmed;
  final VoidCallback onDismiss;
  final Plant? plantToDelete;

  const DeleteDialogPlant({
    super.key,
    required this.showDialog,
    required this.onDeleteConfirmed,
    required this.onDismiss,
    required this.plantToDelete,
  });

  @override
  Widget build(BuildContext context) {
    return showDialog
        ? AlertDialog(
            backgroundColor: pink,
            content: SizedBox(
              height: 260,
              width: 260,
              child: Column(
                mainAxisAlignment: MainAxisAlignment
                    .spaceBetween, 
                children: [
                  const SizedBox(height: 10),
                  Text(
                    "ARE YOU SURE YOU WANT TO DELETE ${plantToDelete?.name.toUpperCase()}?",
                    style: const TextStyle(fontSize: 16, color: Colors.white),
                    textAlign: TextAlign.center,
                  ),
              
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      CustomButton(
                        text: "CANCEL",
                        onPressed: onDismiss,
                        customColor: hotPink,
                      ),
                      CustomButton(
                        onPressed: () {
                          onDeleteConfirmed(plantToDelete!.id!);
                        },
                        text: "DELETE",
                        customColor: hotPink,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          )
        : const SizedBox.shrink();
  }
}
