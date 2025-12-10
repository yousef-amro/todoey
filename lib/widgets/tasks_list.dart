import 'package:flutter/material.dart';
import 'package:todoey/widgets/tasks_title.dart';

class TasksList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [TasksTitle()],
    );
  }
}
