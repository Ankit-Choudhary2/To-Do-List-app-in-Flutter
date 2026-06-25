import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

// ignore: must_be_immutable
class ToDoTile extends StatelessWidget {
  final String taskname;
  final bool takscompleted;
  Function(bool?)? onChanged;
  Function(BuildContext)? deletefunction;
  
  ToDoTile({super.key,
  required this.taskname,
  required this.takscompleted,
  required this.onChanged,
  required this.deletefunction,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(25.0),
        child: Slidable(
          endActionPane: ActionPane(
          motion: const StretchMotion(),
          children: [
            SlidableAction(onPressed: deletefunction,
            icon: Icons.delete,
            backgroundColor: const Color.fromARGB(255, 247, 84, 72),
            borderRadius: BorderRadius.circular(9),
            )
          ],
        ),
          child: Container(
            padding: EdgeInsets.all(18.0) ,
            decoration: BoxDecoration(
              color: Colors.yellow,
              borderRadius: BorderRadius.circular(12)
              ),
            child: Row(
              children: [
                     //checkbox
                Checkbox(
          
                  value: takscompleted, 
                  onChanged: onChanged,
                  activeColor: const Color.fromARGB(255, 35, 67, 110),
                ),
          
                //taskname
                Text(
                  taskname,
                  style: TextStyle(
                    decoration: takscompleted 
                    ? TextDecoration.lineThrough 
                    : TextDecoration.none
                  ),
                  ), 
              ],
            ),
          ),
        ),
    );
  }
}