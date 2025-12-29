import 'package:flutter/material.dart';
import '../models/todo.dart';

class TodoCard extends StatelessWidget {
  final Todo todo;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const TodoCard({
    super.key,
    required this.todo,
    required this.onEdit,
    required this.onDelete,
  });

  Color _categoryColor() {
    switch (todo.category) {
      case "Assignment":
        return Colors.redAccent;
      case "Exam":
        return Colors.orange;
      case "Personal":
        return Colors.green;
      default:
        return Colors.blue;
    }
  }

  String _formatDateTime() {
    if (todo.dueDate == null && todo.dueTime == null) {
      return "No due date";
    }

    String dateStr = "";
    if (todo.dueDate != null) {
      dateStr =
          "${todo.dueDate!.day}/${todo.dueDate!.month}/${todo.dueDate!.year}";
    }

    String timeStr = "";
    if (todo.dueTime != null) {
      timeStr =
          "${todo.dueTime!.hour.toString().padLeft(2, '0')}:${todo.dueTime!.minute.toString().padLeft(2, '0')}";
    }

    if (dateStr.isNotEmpty && timeStr.isNotEmpty) {
      return "$dateStr at $timeStr";
    } else if (dateStr.isNotEmpty) {
      return dateStr;
    } else {
      return timeStr;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  backgroundColor: _categoryColor(),
                  radius: 28,
                  child: const Icon(Icons.task, color: Colors.white, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        todo.title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        todo.category,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (todo.description.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(left: 56, bottom: 12),
                child: Text(
                  todo.description,
                  style: const TextStyle(fontSize: 14, color: Colors.grey),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            Padding(
              padding: const EdgeInsets.only(left: 56),
              child: Row(
                children: [
                  const Icon(
                    Icons.calendar_today,
                    size: 16,
                    color: Colors.indigo,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    _formatDateTime(),
                    style: const TextStyle(
                      fontSize: 13,
                      color: Colors.indigo,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  icon: const Icon(Icons.edit, color: Colors.blue),
                  onPressed: onEdit,
                  tooltip: "Edit task",
                ),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: onDelete,
                  tooltip: "Delete task",
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
