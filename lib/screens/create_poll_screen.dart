import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class CreatePollScreen extends StatefulWidget {
  const CreatePollScreen({super.key});

  @override
  State<CreatePollScreen> createState() => _CreatePollScreenState();
}

class _CreatePollScreenState extends State<CreatePollScreen> {
  final _formKey = GlobalKey<FormState>();
  final _questionCtl = TextEditingController();
  final _descCtl = TextEditingController();
  final _categoryCtl = TextEditingController();
  final _pointsCtl = TextEditingController(text: '100');
  final _choiceCtl = TextEditingController();
  final List<String> _choices = [];
  DateTime _deadline = DateTime.now().add(const Duration(days: 1));
  bool _isSaving = false;

  @override
  void dispose() {
    _questionCtl.dispose();
    _descCtl.dispose();
    _categoryCtl.dispose();
    _pointsCtl.dispose();
    _choiceCtl.dispose();
    super.dispose();
  }

  Future<void> _pickDeadline() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _deadline,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (date == null || !mounted) {
      return;
    }

    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_deadline),
    );
    if (time == null) {
      return;
    }

    setState(() {
      _deadline = DateTime(
        date.year,
        date.month,
        date.day,
        time.hour,
        time.minute,
      );
    });
  }

  Future<void> _savePoll() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    if (_choices.length < 2) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Add at least two choices.')),
      );
      return;
    }

    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please sign in before creating a poll.')),
      );
      return;
    }

    setState(() => _isSaving = true);
    try {
      await FirebaseFirestore.instance.collection('polls').add({
        'question': _questionCtl.text.trim(),
        'description': _descCtl.text.trim(),
        'category': _categoryCtl.text.trim(),
        'deadline': Timestamp.fromDate(_deadline),
        'points': int.parse(_pointsCtl.text.trim()),
        'choices': _choices,
        'creatorId': user.uid,
        'confirmed': false,
        'createdAt': FieldValue.serverTimestamp(),
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Poll created.')),
        );
        Navigator.pop(context);
      }
    } on FirebaseException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.message ?? 'Could not create poll.')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final deadlineText =
        '${_deadline.month}/${_deadline.day}/${_deadline.year} '
        '${TimeOfDay.fromDateTime(_deadline).format(context)}';

    return Scaffold(
      appBar: AppBar(title: const Text('Create Poll')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _questionCtl,
                decoration: const InputDecoration(labelText: 'Question'),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Question is required.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _descCtl,
                decoration: const InputDecoration(labelText: 'Description'),
                maxLines: 3,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _categoryCtl,
                decoration: const InputDecoration(labelText: 'Category'),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Category is required.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _pointsCtl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Points'),
                validator: (value) {
                  final points = int.tryParse(value ?? '');
                  if (points == null || points <= 0) {
                    return 'Enter a positive points value.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Deadline'),
                subtitle: Text(deadlineText),
                trailing: const Icon(Icons.calendar_month),
                onTap: _pickDeadline,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _choiceCtl,
                      decoration: const InputDecoration(labelText: 'Add choice'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    onPressed: () {
                      final value = _choiceCtl.text.trim();
                      if (value.isNotEmpty) {
                        setState(() {
                          _choices.add(value);
                          _choiceCtl.clear();
                        });
                      }
                    },
                    child: const Text('Add'),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                children: _choices
                    .map(
                      (choice) => InputChip(
                        label: Text(choice),
                        onDeleted: () => setState(() => _choices.remove(choice)),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _isSaving ? null : _savePoll,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  child: _isSaving
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Create Poll'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
