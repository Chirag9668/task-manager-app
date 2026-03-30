import 'package:flutter/material.dart';
import '../model/task.dart';

class AddTaskScreen extends StatefulWidget {
  final List<Task> tasks;
  final Task? existingTask;

  AddTaskScreen({required this.tasks, this.existingTask});

  @override
  _AddTaskScreenState createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  TextEditingController title = TextEditingController();
  TextEditingController desc = TextEditingController();
  DateTime? date;
  TaskStatus status = TaskStatus.todo;
  String? blockedBy;
  bool loading = false;

  @override
  void initState() {
    super.initState();
    if (widget.existingTask != null) {
      title.text = widget.existingTask!.title;
      desc.text = widget.existingTask!.description;
      date = widget.existingTask!.dueDate;
      status = widget.existingTask!.status;
      blockedBy = widget.existingTask!.blockedBy;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add/Edit Task")),
      body: Column(children: [
        TextField(controller: title),
        TextField(controller: desc),
        ElevatedButton(
            onPressed: () async {
              date = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2020),
                  lastDate: DateTime(2100));
              setState(() {});
            },
            child: Text("Pick Date")),
        SizedBox(height: 20),
        ElevatedButton(
            onPressed: loading
                ? null
                : () async {
                    setState(() => loading = true);
                    await Future.delayed(Duration(seconds: 2));

                    Navigator.pop(
                        context,
                        Task(
                            id: widget.existingTask?.id ??
                                DateTime.now().toString(),
                            title: title.text,
                            description: desc.text,
                            dueDate: date ?? DateTime.now(),
                            status: status,
                            blockedBy: blockedBy));
                  },
            child: loading ? CircularProgressIndicator() : Text("Save"))
      ]),
    );
  }
}