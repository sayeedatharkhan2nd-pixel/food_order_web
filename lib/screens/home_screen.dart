import 'package:flutter/material.dart';
import '../models/todo.dart';
import '../widgets/todo_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Todo> todos = [];

  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  String selectedCategory = "Assignment";
  DateTime? selectedDueDate;
  TimeOfDay? selectedDueTime;
  int? editingIndex;

  void _resetForm() {
    titleController.clear();
    descriptionController.clear();
    selectedCategory = "Assignment";
    selectedDueDate = null;
    selectedDueTime = null;
    editingIndex = null;
  }

  void _addOrUpdateTodo() {
    if (titleController.text.isEmpty) return;

    setState(() {
      if (editingIndex != null) {
        todos[editingIndex!] = todos[editingIndex!].copyWith(
          title: titleController.text,
          description: descriptionController.text,
          category: selectedCategory,
          dueDate: selectedDueDate,
          dueTime: selectedDueTime,
        );
      } else {
        todos.add(
          Todo(
            id: DateTime.now().millisecondsSinceEpoch.toString(),
            title: titleController.text,
            description: descriptionController.text,
            category: selectedCategory,
            createdAt: DateTime.now(),
            dueDate: selectedDueDate,
            dueTime: selectedDueTime,
          ),
        );
      }
    });

    _resetForm();
  }

  void _editTodo(int index) {
    setState(() {
      editingIndex = index;
      titleController.text = todos[index].title;
      descriptionController.text = todos[index].description;
      selectedCategory = todos[index].category;
      selectedDueDate = todos[index].dueDate;
      selectedDueTime = todos[index].dueTime;
    });
  }

  void _deleteTodo(int index) {
    setState(() {
      todos.removeAt(index);
      if (editingIndex == index) {
        _resetForm();
      }
    });
  }

  Future<void> _pickDueDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDueDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        selectedDueDate = picked;
      });
    }
  }

  Future<void> _pickDueTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: selectedDueTime ?? TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() {
        selectedDueTime = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("🎓 Student To-Do Planner"),
        centerTitle: true,
      ),
      body: Row(children: [_buildLeftPanel(), _buildTodoList()]),
    );
  }

  // LEFT PANEL (ADD TASK)
  Widget _buildLeftPanel() {
    return Container(
      width: 350,
      padding: const EdgeInsets.all(16),
      color: Colors.white,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              editingIndex != null ? "Edit Task" : "Add New Task",
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: "Task Title",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: descriptionController,
              decoration: const InputDecoration(
                labelText: "Task Description",
                border: OutlineInputBorder(),
                alignLabelWithHint: true,
              ),
              maxLines: 3,
            ),

            const SizedBox(height: 15),

            DropdownButtonFormField(
              initialValue: selectedCategory,
              items: const [
                DropdownMenuItem(
                  value: "Assignment",
                  child: Text("Assignment"),
                ),
                DropdownMenuItem(value: "Exam", child: Text("Exam")),
                DropdownMenuItem(value: "Personal", child: Text("Personal")),
              ],
              onChanged: (value) {
                setState(() {
                  selectedCategory = value!;
                });
              },
              decoration: const InputDecoration(
                labelText: "Category",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            GestureDetector(
              onTap: _pickDueDate,
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Due Date",
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                        Text(
                          selectedDueDate != null
                              ? "${selectedDueDate!.day}/${selectedDueDate!.month}/${selectedDueDate!.year}"
                              : "Select a date",
                          style: const TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                    const Icon(Icons.calendar_today, color: Colors.indigo),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 15),

            GestureDetector(
              onTap: _pickDueTime,
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Due Time",
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                        Text(
                          selectedDueTime != null
                              ? "${selectedDueTime!.hour.toString().padLeft(2, '0')}:${selectedDueTime!.minute.toString().padLeft(2, '0')}"
                              : "Select a time",
                          style: const TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                    const Icon(Icons.access_time, color: Colors.indigo),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _addOrUpdateTodo,
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 45),
                    ),
                    child: Text(
                      editingIndex != null ? "Update Task" : "Add Task",
                    ),
                  ),
                ),
                if (editingIndex != null) ...[
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _resetForm();
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey,
                      minimumSize: const Size(45, 45),
                    ),
                    child: const Icon(Icons.clear, color: Colors.white),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  // RIGHT PANEL (TASK LIST)
  Widget _buildTodoList() {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: todos.isEmpty
            ? const Center(
                child: Text(
                  "No tasks yet.\nAdd your first task!",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, color: Colors.grey),
                ),
              )
            : ListView.builder(
                itemCount: todos.length,
                itemBuilder: (context, index) {
                  return TodoCard(
                    todo: todos[index],
                    onEdit: () => _editTodo(index),
                    onDelete: () => _deleteTodo(index),
                  );
                },
              ),
      ),
    );
  }
}
