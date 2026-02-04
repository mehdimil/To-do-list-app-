import 'package:hive_flutter/hive_flutter.dart';


class ToDoDatabase {
  List toDoList = [];

  //reference the hive box
  final _myBox = Hive.box('myBox');

  //create initial data
  void createInitialData() {
    toDoList = [
      ["download the app", false],
      ["use the app", false],
    ];


  }

  void loadData() {
    toDoList = _myBox.get("TODOLIST");
  }

  void updateDatabase() {
    _myBox.put("TODOLIST", toDoList);
  }
}