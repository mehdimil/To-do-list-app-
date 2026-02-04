import 'package:flutter/material.dart';
import 'package:flutter_application_1/data/database.dart';
import 'package:flutter_application_1/util/dialog-box.dart';
import 'package:flutter_application_1/util/todo-tile.dart';
import 'package:hive_flutter/hive_flutter.dart';
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}
    class _HomePageState extends State<HomePage> {

      final _mybox = Hive.box('mybox');
      
      ToDoDatabase db = ToDoDatabase();

      final _controller = TextEditingController();

                
          @override
          void initState() {
            super.initState();

            if (_mybox.get("TODOLIST") == null) {
              db.createInitialData();
            } else {
              db.loadData();
            }
          }



      void checkboxChanged(bool? value, int index) {
       setState(() {
         db.toDoList[index][1] = !db.toDoList[index][1];   
       });
       db.updateDatabase();
      }
      
      void saveNewTask() {
        setState(() {
          db.toDoList.add([_controller.text, false]);
          _controller.clear();
        });
        Navigator.of(context).pop();
         db.updateDatabase();
      }


      void creatanewtask() {
        showDialog(
          context: context,
          builder: (context){
            return DialogBox(
              Controller: _controller,
              onSave: saveNewTask,
              onCancel: () => Navigator.of(context).pop(),
            );
            
          }
        );
      }

      void deleteTask(int index) {
        setState(() {
          db.toDoList.removeAt(index);
        });
         db.updateDatabase();
      }

  @override
  Widget build(BuildContext context) {
    return Scaffold(    
      backgroundColor: Colors.blue[200],
      appBar:AppBar(title: Text('TO DO LIST'), elevation: 0, backgroundColor: Colors.blue,titleTextStyle: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900  ),centerTitle: true,),
      floatingActionButton: FloatingActionButton(onPressed:creatanewtask,
      child: Icon(Icons.add),
      backgroundColor: Colors.black12,
      ),
      body: ListView.builder(
        itemCount: db.toDoList.length,
        itemBuilder: (context , index){
          return ToDoTile(
            taskName: db.toDoList[index][0],
            taskCompleted: db.toDoList[index][1],
            onChanged: (value) => checkboxChanged(value, index),
            deleteFunction: (context) => deleteTask(index),
              );
            
            },
          ),
        
        
      );
    
  }
}