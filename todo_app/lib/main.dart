import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: "Todo App", home: const TodoPage());
  }
}

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  final TextEditingController controller = TextEditingController();

  List<Map<String, dynamic>> tasks = [];

  void addTask(String task) {
    setState(() {
      tasks.add({"titulo": task, "concluido": false});
    });

    controller.clear();
  }

  void toggleTask(int index) {
    setState(() {
      tasks[index]["concluido"] = !tasks[index]["concluido"];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Minhas tarefas")),
      body: Column(
        children: [
          TextField(
            controller: controller,
            decoration: InputDecoration(hintText: "Nova tarefa"),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                var task = tasks[index];
                return task["concluido"]
                    ? SizedBox()
                    : ListTile(
                        title: Text(
                          task["titulo"],
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        leading: Checkbox(
                          value: task["concluido"],
                          onChanged: (value) => toggleTask(index),
                        ),
                      );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => addTask(controller.text),
        child: Icon(Icons.add),
      ),
    );
  }
}
