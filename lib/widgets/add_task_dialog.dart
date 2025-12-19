// lib/widgets/add_task_dialog.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/task_model.dart';

class AddTaskDialog extends StatefulWidget {
  final Function(Task) onTaskAdded;

  const AddTaskDialog({Key? key, required this.onTaskAdded}) : super(key: key);

  @override
  _AddTaskDialogState createState() => _AddTaskDialogState();
}

class _AddTaskDialogState extends State<AddTaskDialog> {
  final _titleController = TextEditingController();
  DateTime? _selectedDate;

  // Örnek takım üyeleri
  final List<String> _teamMembers = ["EB", "MA", "MY", "AG"];
  final List<String> _selectedAssignees = [];

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("Yeni Görev Ekle"),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: "Görev Adı",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            // Tarih Seçici
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(
                _selectedDate == null
                    ? "Bitiş Tarihi Seç"
                    : "Tarih: ${DateFormat('dd.MM.yyyy').format(_selectedDate!)}",
              ),
              trailing: const Icon(Icons.calendar_month),
              onTap: () async {
                final DateTime? picked = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime.now(),
                  lastDate: DateTime(2030),
                );
                if (picked != null) setState(() => _selectedDate = picked);
              },
            ),

            const SizedBox(height: 10),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Kime Atanacak?",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 8),

            // Takım Üyeleri Seçimi (Chip Yapısı)
            Wrap(
              spacing: 8.0,
              children: _teamMembers.map((member) {
                final isSelected = _selectedAssignees.contains(member);
                return FilterChip(
                  label: Text(member),
                  selected: isSelected,
                  onSelected: (bool selected) {
                    setState(() {
                      selected
                          ? _selectedAssignees.add(member)
                          : _selectedAssignees.remove(member);
                    });
                  },
                );
              }).toList(),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("İptal"),
        ),
        ElevatedButton(
          onPressed: () {
            if (_titleController.text.isNotEmpty) {
              final newTask = Task(
                id: DateTime.now().toString(),
                title: _titleController.text,
                assignees: _selectedAssignees,
                dueDate: _selectedDate,
                startDate: DateTime.now(),
                isCompleted: false,
              );
              widget.onTaskAdded(newTask);
              Navigator.pop(context);
            }
          },
          child: const Text("Ekle"),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }
}
