import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:my_first_app/data/database.dart';
import 'package:my_first_app/utilities/dialogbox.dart';
import 'package:my_first_app/utilities/to_do_tile.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  final _myBox = Hive.box('myBox');

  final _controller = TextEditingController();

  ToDoDatabase db = ToDoDatabase();

  @override
  void initState() {
    //if this is the first time ever opening the app, 
    if (_myBox.get("TODOTASK") == null) {
      db.createInitialData();
    } else{
      db.loadData();
    }
    super.initState();
  }
  

  void saveNewTask() {
    setState(() {
      db.todotasks.add([ _controller.text, false]);
    });
    db.updateData();
    Navigator.of(context).pop();
    _controller.clear(); 
  }

  void checkBoxChanged(bool? value, int index) {
      setState(() {
        db.todotasks[index][1] = !db.todotasks[index][1];
      });
      db.updateData();
  }

  void createnewtask() {
    showDialog(
      context: context, 
      builder: (context) {
        return Dialogbox(
          controller: _controller,
          onCancel: () => Navigator.of(context).pop() ,
          onSave: saveNewTask,
        ) ;
      }
    );

  }

  void deletetask(int index) {
    setState(() {
      db.todotasks.removeAt(index);
    });
    db.updateData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.yellow[200],
      appBar: AppBar(
        backgroundColor: Colors.yellow,
        title: const Center(child: Text('TO DO LIST')),
        elevation: 0,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: createnewtask ,
        backgroundColor: Colors.yellow,
        child: Icon(Icons.add),
        ),
      body: ListView.builder(
        itemCount: db.todotasks.length,
        itemBuilder: (context, index) {
          return ToDoTile(
            taskname: db.todotasks[index][0], 
            takscompleted: db.todotasks[index][1], 
            onChanged: (value) => checkBoxChanged(value, index) , 
            deletefunction:(context) => deletetask(index),
            );
        }
      ) 
    );
  }
}