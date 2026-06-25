import 'package:flutter/material.dart';
import 'package:my_first_app/utilities/dialogbox.dart';
import 'package:my_first_app/utilities/to_do_tile.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _controller = TextEditingController();

  List todotasks = [
    ["Finish Homework", false],
    ["Do exercise", false]
  ];

  void saveNewTask() {
    setState(() {
      todotasks.add([ _controller.text, false]);
    });
    Navigator.of(context).pop();
    _controller.clear(); 
  }

  void checkBoxChanged(bool? value, int index) {
      setState(() {
        todotasks[index][1] = !todotasks[index][1];
      });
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
      todotasks.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.yellow[200],
      appBar: AppBar(
        backgroundColor: Colors.yellow,
        title: Text('                  TO DO LIST'),
        elevation: 0,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: createnewtask ,
        backgroundColor: Colors.yellow,
        child: Icon(Icons.add),
        ),
      body: ListView.builder(
        itemCount: todotasks.length,
        itemBuilder: (context, index) {
          return ToDoTile(
            taskname: todotasks[index][0], 
            takscompleted: todotasks[index][1], 
            onChanged: (value) => checkBoxChanged(value, index) , 
            deletefunction:(context) => deletetask(index),
            );
        }
      ) 
    );
  }
}