import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:time_tracker/models/time_entry.dart';
import 'package:time_tracker/provider/time_entry_provider.dart';

class AddTimeEntryScreen extends StatefulWidget {
  const AddTimeEntryScreen({super.key});

  @override
  State<AddTimeEntryScreen> createState() => _AddTimeEntryScreenState();
}

class _AddTimeEntryScreenState extends State<AddTimeEntryScreen> {
  final _formKey = GlobalKey<FormState>();

  String? _selectedProjectId;
  String? _selectedTaskId;
  double _totalTime = 0.0;
  DateTime _date = DateTime.now();
  String _notes = '';

  final TextEditingController _timeController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();

  @override
  void dispose() {
    _timeController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() => _date = picked);
    }
  }

  void _save() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      final provider = Provider.of<TimeEntryProvider>(context, listen: false);
      provider.addTimeEntry(
        TimeEntry(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          projectId: _selectedProjectId!,
          taskId: _selectedTaskId!,
          totalTime: _totalTime,
          date: _date,
          notes: _notes,
        ),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Add Time Entry',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF009688),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Consumer<TimeEntryProvider>(
        builder: (context, provider, _) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Project Dropdown
                  const Text('Project',
                      style: TextStyle(fontSize: 12, color: Colors.grey)),
                  DropdownButtonFormField<String>(
                    initialValue: _selectedProjectId,
                    decoration: const InputDecoration(
                      border: UnderlineInputBorder(),
                    ),
                    hint: const Text('Select Project'),
                    items: provider.projects.map((p) {
                      return DropdownMenuItem<String>(
                        value: p.id,
                        child: Text(p.name),
                      );
                    }).toList(),
                    onChanged: (val) => setState(() => _selectedProjectId = val),
                    validator: (val) =>
                        val == null ? 'Please select a project' : null,
                  ),
                  const SizedBox(height: 16),

                  // Task Dropdown
                  const Text('Task',
                      style: TextStyle(fontSize: 12, color: Colors.grey)),
                  DropdownButtonFormField<String>(
                    initialValue: _selectedTaskId,
                    decoration: const InputDecoration(
                      border: UnderlineInputBorder(),
                    ),
                    hint: const Text('Select Task'),
                    items: provider.tasks.map((t) {
                      return DropdownMenuItem<String>(
                        value: t.id,
                        child: Text(t.name),
                      );
                    }).toList(),
                    onChanged: (val) => setState(() => _selectedTaskId = val),
                    validator: (val) =>
                        val == null ? 'Please select a task' : null,
                  ),
                  const SizedBox(height: 16),

                  // Date picker
                  const Text('Date',
                      style: TextStyle(fontSize: 12, color: Colors.grey)),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text(
                        DateFormat('yyyy-MM-dd').format(_date),
                        style: const TextStyle(fontSize: 16),
                      ),
                      const SizedBox(width: 12),
                      TextButton(
                        onPressed: _pickDate,
                        child: const Text(
                          'Select Date',
                          style: TextStyle(color: Color(0xFF009688)),
                        ),
                      ),
                    ],
                  ),
                  const Divider(),
                  const SizedBox(height: 8),

                  // Total Time
                  TextFormField(
                    controller: _timeController,
                    decoration: const InputDecoration(
                      labelText: 'Total Time (in hours)',
                      border: UnderlineInputBorder(),
                    ),
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter total time';
                      }
                      if (double.tryParse(value) == null) {
                        return 'Please enter a valid number';
                      }
                      return null;
                    },
                    onSaved: (value) =>
                        _totalTime = double.parse(value!),
                  ),
                  const SizedBox(height: 16),

                  // Notes
                  TextFormField(
                    controller: _notesController,
                    decoration: const InputDecoration(
                      labelText: 'Note',
                      border: UnderlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter some notes';
                      }
                      return null;
                    },
                    onSaved: (value) => _notes = value!,
                    maxLines: 3,
                  ),
                  const SizedBox(height: 24),

                  // Save Button
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF009688),
                      foregroundColor: Colors.white,
                    ),
                    onPressed: _save,
                    child: const Text('Save Time Entry'),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
