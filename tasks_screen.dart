import 'package:flutter/material.dart';
 import 'package:project/models/task.dart';
import 'package:project/models/task_data.dart';
import 'package:project/screens/add_task_screen.dart';
import 'package:project/widgets/tasks_list.dart';
import 'package:provider/provider.dart';

class TasksScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            isScrollControlled: true,
            context: context,
            builder: (context) => SingleChildScrollView(
              child: Container(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom,
                ),
                child: AddTaskScreen((newTaskTitle) {
                 ;
                }),
              ),
            ),
          );
        },
        backgroundColor: Color.fromARGB(255, 97, 227, 214),
        child: Icon(Icons.add),
      ),
      backgroundColor: const Color.fromARGB(255, 128, 216, 208),
      body: Container(
        padding: EdgeInsets.only(top: 60, left: 20, right: 20, bottom: 80),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.playlist_add_check, size: 40, color: Colors.white),
                SizedBox(width: 20),
                Text(
                  "DoTasks",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            Text(
              "${Provider.of<TaskData>(context).task.length} Tasks",
              style: TextStyle(fontSize: 18, color: Colors.white),
            ),
            SizedBox(height: 20),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: TasksList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
