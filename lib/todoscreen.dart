import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'todocubit.dart';
import 'Todostates.dart';

class Todoscreen extends StatelessWidget {
  Todoscreen({super.key});
  // Controller for the task input field

  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<Todocubit, Todostate>(
      builder: (context, state) {
        return Scaffold(
          appBar: PreferredSize(
            preferredSize: const Size.fromHeight(220),
            child: AppBar(
              backgroundColor: Colors.deepPurple,
              flexibleSpace: SafeArea(
                child: Padding(
                  padding:EdgeInsets.all(20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("To Do App",style: TextStyle(color: Colors.white,fontSize: 30,fontWeight: FontWeight.bold,),),
                       SizedBox(height: 25),
                      Row(
                        children: [
                          Expanded(
                            // Text field for entering a new task
                            child: TextField(
                              controller: controller,
                              decoration: InputDecoration(
                                hintText: "Add Task",
                                filled: true,
                                fillColor: Colors.white,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                  borderSide: BorderSide.none,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 10),
                          // Button to add a new task
                          ElevatedButton(
                            // Check if the text field is not empty
                          // then add the task and clear the input
                            onPressed: () {
                              if (controller.text.trim().isNotEmpty) {
                                context.read<Todocubit>().addTask(
                                  controller.text.trim(),
                                );
                                controller.clear();
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              minimumSize: Size(60, 55),
                              backgroundColor: Colors.white,
                              foregroundColor: Colors.deepPurple,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                            child: Icon(Icons.add),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
// Display tasks or show an empty message
          body: Builder(
            builder: (context) {
              final cubit = context.read<Todocubit>();
              // Show this message when there are no tasks
              if (cubit.tasks.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.assignment, size: 80, color: Colors.grey),
                      SizedBox(height: 10),
                      Text("No Tasks Yet",style: TextStyle(fontSize: 22,fontWeight: FontWeight.bold,),),
                      Text("Add your first task",style: TextStyle(color: Colors.grey),),
                    ],
                  ),
                );
              }
              // Display all tasks
              return ListView.builder(
                padding: EdgeInsets.all(15),
                itemCount: cubit.tasks.length,
                itemBuilder: (context, index) {
                  return Card(
                    margin:EdgeInsets.only(bottom: 10),
                    child: ListTile(
                      leading: Checkbox(
                        value: cubit.completed[index],
                        onChanged: (value) {
                          context.read<Todocubit>().toggleComplete(index);
                        },
                      ),
                      title: Text(
                        cubit.tasks[index],
                        style: TextStyle(
                          decoration: cubit.completed[index]? TextDecoration.lineThrough: TextDecoration.none,
                        ),
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            onPressed: () {
                              TextEditingController editController =
                                  TextEditingController(
                                    text: cubit.tasks[index],
                                  );

                              showDialog(
                                context: context,
                                builder: (context) {
                                  return AlertDialog(
                                    title:Text("Edit Task"),
                                    content: TextField(
                                      controller: editController,
                                      decoration:InputDecoration(
                                        hintText: "Enter new task",
                                      ),
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () {
                                          Navigator.pop(context);
                                        },
                                        child:Text("Cancel"),
                                      ),
                                      ElevatedButton(
                                        onPressed: () {
                                          if (editController.text.trim().isNotEmpty) {
                                            context.read<Todocubit>().editTask(index,editController.text.trim(),
                                            );
                                          }
                                          Navigator.pop(context);
                                        },
                                        child: const Text("Save"),
                                      ),
                                    ],
                                  );
                                },
                              );
                            },
                            icon:Icon(Icons.edit, color: Colors.blue),
                          ),
                          IconButton(
                            onPressed: () {
                              context.read<Todocubit>().deleteTask(index);
                            },
                            icon:Icon(Icons.delete, color: Colors.red),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          ),
          floatingActionButton: FloatingActionButton(
            backgroundColor: Colors.deepPurple,
            onPressed: () {
              context.read<Todocubit>().clearAllTasks();
            },
            child:Icon(Icons.delete_sweep, color: Colors.white),
          ),
        );
      },
    );
  }
}
