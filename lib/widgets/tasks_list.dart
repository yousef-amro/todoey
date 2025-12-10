import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:todoey/widgets/tasks_title.dart';
import 'package:todoey/models/task_data.dart';

class TasksList extends StatelessWidget {
  const TasksList({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<TaskData>(
      builder: (context, taskData, child) {
        final tasks = taskData.tasks;

        return ListView.builder(
          itemCount: taskData.taskCount,
          itemBuilder: (context, index) {
            final task = tasks[index];

            return TaskTile(
              taskTitle: task.name,
              isChecked: task.isDone,
              onCheckboxChanged: (value) {
                taskData.updateTask(task);
              },
              onLongPress: () {
                taskData.deleteTask(task);
              },
              checkboxCallback: (checkboxState) {},
              longPressCallback: () {},
            );
          },
        );
      },
    );
  }
}
