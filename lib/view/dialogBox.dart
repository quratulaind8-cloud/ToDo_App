import 'package:flutter/material.dart';
import 'package:todoapp/utils/custom_colors.dart';
import 'package:todoapp/view/button.dart';

class Dialogbox extends StatelessWidget 
{
  final TextEditingController titleController;
  final TextEditingController descController;
  final VoidCallback onSave;
  final VoidCallback onCancel;

  const Dialogbox(
  {
    super.key,
    required this.titleController,
    required this.descController,
    required this.onSave,
    required this.onCancel,
  }
  );

  @override
  Widget build(BuildContext context) 
  {
    return AlertDialog(
      backgroundColor:Color.fromARGB(255, 233, 197, 209),
      content: SizedBox
      (
        height: 250,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: 
          [
            // Title field
            Container(


              child: TextField(
                    
                controller: titleController,
                decoration: InputDecoration
                (
                  border: OutlineInputBorder(
                   borderSide:BorderSide(color:darkPink),
                    borderRadius: BorderRadius.circular(12),
                    
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color:darkPink),
                  ),
                   labelText: "Task title", 
                  labelStyle: TextStyle(color: Colors.black87),
                ),
              ),
            ),
            // Description field

            TextField(
              controller: descController,
              decoration:InputDecoration(
               border: OutlineInputBorder(
               borderSide: BorderSide(color:darkPink), 
               borderRadius: BorderRadius.circular(12)
          
              ),
              focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color:darkPink), 
              ),
                labelText: "Task description (optional)", 
                labelStyle: TextStyle(color: Colors.black87),

              ),
            ),
            // Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: 
              [
                Buttons(text: "Save", onPressed: onSave),

                SizedBox(width: 8),
                
                Buttons(text: "Cancel", onPressed: onCancel),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
