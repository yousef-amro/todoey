import 'package:flutter/material.dart';

class TaskTile extends StatelessWidget {
  final bool isChecked;
  final String taskTitle;
  final ValueChanged<bool?> onCheckboxChanged;
  final VoidCallback? onLongPress;

  const TaskTile({
    Key? key,
    required this.isChecked,
    required this.taskTitle,
    required this.onCheckboxChanged,
    this.onLongPress,
    required Null Function(dynamic checkboxState) checkboxCallback,
    required Null Function() longPressCallback,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onLongPress: onLongPress,
      title: Text(
        taskTitle,
        style: TextStyle(
          decoration: isChecked ? TextDecoration.lineThrough : null,
        ),
      ),
      trailing: Checkbox(
        activeColor: Colors.lightBlueAccent,
        value: isChecked,
        onChanged: onCheckboxChanged,
      ),
    );
  }
}
