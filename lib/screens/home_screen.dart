import 'package:flutter/material.dart';
import '../model/task.dart';
import '../services/api_service.dart';
import 'add_task_screen.dart';
import '../widgets/task_card.dart';
import 'dart:async';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Task> tasks = [];
  List<Task> suggestions = [];
  String search = "";
  TaskStatus? filter;
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    loadTasks();
  }

  void loadTasks() async {
    final data = await ApiService.getTasks();
    setState(() => tasks = data);
  }

  String formatStatus(TaskStatus s) {
    switch (s) {
      case TaskStatus.todo:
        return "To-Do";
      case TaskStatus.inProgress:
        return "In Progress";
      case TaskStatus.done:
        return "Done";
    }
  }

  void onSearchChanged(String query) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();

    _debounce = Timer(const Duration(milliseconds: 300), () {
      setState(() {
        search = query;
        suggestions = tasks
            .where((t) =>
                t.title.toLowerCase().contains(query.toLowerCase()))
            .toList();
      });
    });
  }

  List<Task> filtered() {
    return tasks.where((t) {
      return t.title.toLowerCase().contains(search.toLowerCase()) &&
          (filter == null || t.status == filter);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final list = filtered();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Task Manager"),
        backgroundColor: Colors.indigo,
        elevation: 0,
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.indigo,
        child: const Icon(Icons.add),
        onPressed: () async {
          final newTask = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AddTaskScreen(tasks: tasks),
            ),
          );
          if (newTask != null) {
            await ApiService.addTask(newTask);
            loadTasks();
          }
        },
      ),

      body: Container(
        padding: const EdgeInsets.all(14),
        color: Colors.grey[100],
        child: Column(
          children: [
            // 🔍 SEARCH BOX
            Material(
              elevation: 2,
              borderRadius: BorderRadius.circular(14),
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Search tasks...",
                  prefixIcon: Icon(Icons.search),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.all(14),
                ),
                onChanged: onSearchChanged,
              ),
            ),

            // 🔥 AUTOCOMPLETE DROPDOWN
            if (search.isNotEmpty && suggestions.isNotEmpty)
              Container(
                margin: const EdgeInsets.only(top: 6),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(color: Colors.black12, blurRadius: 6)
                  ],
                ),
                child: Column(
                  children: suggestions
                      .take(5)
                      .map((t) => ListTile(
                            title: Text(t.title),
                            onTap: () {
                              setState(() {
                                search = t.title;
                                suggestions.clear();
                              });
                            },
                          ))
                      .toList(),
                ),
              ),

            const SizedBox(height: 12),

            // FILTER CHIP STYLE
            Wrap(
              spacing: 8,
              children: [
                ChoiceChip(
                  label: Text("All"),
                  selected: filter == null,
                  onSelected: (_) => setState(() => filter = null),
                ),
                ...TaskStatus.values.map((s) => ChoiceChip(
                      label: Text(formatStatus(s)),
                      selected: filter == s,
                      onSelected: (_) => setState(() => filter = s),
                    ))
              ],
            ),

            const SizedBox(height: 14),

            // LIST
            Expanded(
              child: list.isEmpty
                  ? const Center(child: Text("No tasks"))
                  : ListView.builder(
                      itemCount: list.length,
                      itemBuilder: (_, i) {
                        final t = list[i];
                        return TaskCard(
                          task: t,
                          statusText: formatStatus(t.status),
                          onDelete: () async {
                            await ApiService.deleteTask(t.id);
                            loadTasks();
                          },
                          onEdit: () async {
                            final updated = await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => AddTaskScreen(
                                  tasks: tasks,
                                  existingTask: t,
                                ),
                              ),
                            );
                            if (updated != null) {
                              await ApiService.updateTask(updated);
                              loadTasks();
                            }
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}