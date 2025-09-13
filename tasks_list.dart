import 'package:flutter/material.dart';
import 'package:project/models/task_data.dart';
import 'package:project/widgets/task_list.dart';
import 'package:provider/provider.dart';
 import 'package:project/models/task_data.dart';

class TasksList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<TaskData>(
      builder: (context, TaskData, child) =>   ListView.builder(
        itemCount: TaskData.task.length,
        itemBuilder: (context, index) {
          return TaskTile(
            isChecked: TaskData.task[index].isDone,
            taskTitle: TaskData.task[index].name,
            CheckboxChange: (newValue) {
              TaskData.updateTask( TaskData.task[index]);
            }, ListTileDelete: () { 
              TaskData.deleteTask(TaskData.task[index]);
             },
          );
        },
      ),
    );
  }
}
