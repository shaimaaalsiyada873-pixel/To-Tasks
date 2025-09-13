import 'package:flutter/material.dart';
import 'package:project/models/task.dart';

class TaskData extends ChangeNotifier{

  List<Task> task = [
    // Task(name: "go shopping"),
    // Task(name: "gift"),
    // Task(name: "car"),
  ];
  void addTask(String newTaskTitle){
    task.add(Task(name: newTaskTitle));
    notifyListeners();
  }
  void updateTask(Task task){
    task.doneChange();
    notifyListeners();

  }
  void deleteTask(Task task){
    task;
    notifyListeners();  
  }
}