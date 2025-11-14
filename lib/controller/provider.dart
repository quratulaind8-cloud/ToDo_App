import 'package:flutter/material.dart';

class ToDoProvider extends ChangeNotifier 
{
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descController = TextEditingController();

  // [title, description, completed]
  List<List<dynamic>> todoList = [
    ["Make project", "Finish Flutter ToDo app", false],
     ["Read Book", "Read 20 pages of 'Atomic Habits'", false],
     ["Prepare Presentation", "Slides for project due tomorrow", false],
  ];

  void addTask() {
    if (titleController.text.isEmpty) return;

    todoList.add(
    [
      titleController.text,
      descController.text,
      false,
    ]);
    titleController.clear();
    descController.clear();
    notifyListeners();
  }

  void deleteTask(int index) 
  {
    todoList.removeAt(index);
    notifyListeners();
  }

  void toggleTask(int index) 
  {
    todoList[index][2] = !todoList[index][2];
    notifyListeners();
  }
}
