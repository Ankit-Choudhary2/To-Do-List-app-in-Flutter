import 'package:hive_flutter/hive_flutter.dart';

class ToDoDatabase {

final _myBox = Hive.box('myBox');

  List todotasks = [];
  
  void createInitialData() {
    todotasks = [
      ["Finish Homework", false],
      ["Do exercise", false]
    ];
  }

  void loadData() {
    todotasks = _myBox.get("TODOTASK");
  }

  void updateData() {
    _myBox.put("TODOTASK", todotasks);
  }
}