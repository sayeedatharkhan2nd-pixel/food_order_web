import 'package:flutter/material.dart';

class Todo {
  final String id;
  final String title;
  final String description;
  final String category;
  final DateTime createdAt;
  final DateTime? dueDate;
  final TimeOfDay? dueTime;

  Todo({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.createdAt,
    this.dueDate,
    this.dueTime,
  });

  Todo copyWith({
    String? id,
    String? title,
    String? description,
    String? category,
    DateTime? createdAt,
    DateTime? dueDate,
    TimeOfDay? dueTime,
  }) {
    return Todo(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      createdAt: createdAt ?? this.createdAt,
      dueDate: dueDate ?? this.dueDate,
      dueTime: dueTime ?? this.dueTime,
    );
  }
}
