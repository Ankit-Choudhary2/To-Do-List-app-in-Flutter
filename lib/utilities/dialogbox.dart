
import 'package:flutter/material.dart';
import 'package:my_first_app/utilities/mybutton.dart';

// ignore: must_be_immutable
class Dialogbox extends StatelessWidget {
  final controller;
  VoidCallback onCancel;
  VoidCallback onSave;


  Dialogbox({
    super.key, 
    required this.controller,
    required this.onCancel,
    required this.onSave,
    });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: const Color.fromARGB(255, 245, 230, 95),
      content: SizedBox(
        height: 110,
        child: Column(children: [
          TextField(
            controller: controller,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              hintText: 'Add a new Task..'
            ),
          ),

          const SizedBox(height: 27,),
          //buttons -->  Cancel || Save 
          Row(children: [
            //Cancel button
            Mybutton(text: 'Cancel', onPressed: onCancel),
             

            const SizedBox(width: 45,),

            //save button
            Mybutton(text: 'Save Task', onPressed: onSave)
          ],)


        ],),
      ),

    );
  }
}