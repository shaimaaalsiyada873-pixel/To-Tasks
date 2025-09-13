import 'package:flutter/material.dart';

class TaskTile extends StatelessWidget {
  final bool isChecked;
  final String taskTitle;
  final void Function(bool?) CheckboxChange;
   final  Function() ListTileDelete ;
  TaskTile({
    required this.isChecked,
    required this.taskTitle,
    required this.CheckboxChange,
    required this.ListTileDelete,
  });
  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        taskTitle,
        style: TextStyle(
          decoration: isChecked ? TextDecoration.lineThrough : null,
        ),
      ),
      trailing: Checkbox(
        activeColor: const Color.fromARGB(255, 128, 216, 208),
        value: isChecked,
        onChanged: CheckboxChange,
      ),
     onLongPress: ListTileDelete() ,
    );
  }
}
