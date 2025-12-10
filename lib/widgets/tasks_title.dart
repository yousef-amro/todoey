import 'package:flutter/material.dart';

class TasksTitle extends StatefulWidget {
  const TasksTitle({super.key});

  @override
  State<TasksTitle> createState() => _TasksTitleState();
}

class _TasksTitleState extends State<TasksTitle> {
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        "Task 1",
        style: TextStyle(
          decoration: isChecked ? TextDecoration.lineThrough : null,
        ),
      ),
      trailing: TaskCheckbox(isChecked, (bool? newValue) {
        setState(() {
          isChecked = newValue ?? false;
        });
      }),
    );
  }
}

class TaskCheckbox extends StatelessWidget {
  const TaskCheckbox(
    this.checkBoxState,
    this.toggleCheckBoxState, {
    super.key,
  });

  final bool checkBoxState;
  final Function(bool?) toggleCheckBoxState;

  @override
  Widget build(BuildContext context) {
    return Checkbox(
      activeColor: Colors.lightBlueAccent,
      value: checkBoxState,
      onChanged: toggleCheckBoxState,
    );
  }
}
