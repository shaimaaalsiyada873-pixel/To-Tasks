import 'package:flutter/material.dart';
import 'package:project/models/task_data.dart';
import 'package:provider/provider.dart';
import 'package:project/models/task_data.dart';
class AddTaskScreen extends StatelessWidget {
  final Function addTaskCallback;

   AddTaskScreen(this.addTaskCallback);

  Widget build(BuildContext context) {
    String? newTaskTitle;
    return Container(
      
      padding: EdgeInsets.all(30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            "Add Tasks",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 20,
              color: Colors.cyan,
              fontWeight: FontWeight.bold,
            ),
          ),
          TextField(autofocus: true, textAlign: TextAlign.center,
          onChanged: (newText) {
            newTaskTitle=newText;
          },

          
          ),
          SizedBox(height: 30,),
          TextButton(
            onPressed: () {
             Provider.of<TaskData>(context,listen:false).addTask(newTaskTitle!);
             Navigator.pop(context);
            },
            style: TextButton.styleFrom(
              backgroundColor: const Color.fromARGB(255, 70, 208, 196),
            ),
            child: Text("Add", style: TextStyle(color: Colors.white,fontSize: 17)),
          ),
        ],
      ),
    );
  }
}
