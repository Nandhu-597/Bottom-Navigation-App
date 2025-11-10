import 'package:flutter/material.dart';

class TasksScreen extends StatelessWidget {
  const TasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tasks'), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          TaskItem(title: 'Complete Flutter Project'),
          TaskItem(title: 'Push Code to GitHub'),
          TaskItem(title: 'Study for Exam'),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.teal,
        child: const Icon(Icons.add),
      ),
    );
  }
}

class TaskItem extends StatelessWidget {
  final String title;

  const TaskItem({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(leading: const Icon(Icons.task), title: Text(title)),
    );
  }
}
