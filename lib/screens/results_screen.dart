import 'package:flutter/material.dart';
import '../models/dummy.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final confirmed = samplePolls.where((p) => p.confirmed).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Results')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: confirmed.isEmpty
            ? Center(child: Text('No results yet', style: Theme.of(context).textTheme.titleLarge))
            : ListView.builder(
                itemCount: confirmed.length,
                itemBuilder: (context, idx) {
                  final p = confirmed[idx];
                  return Card(
                    child: ListTile(
                      title: Text(p.title),
                      subtitle: Text('Winning: ${p.choices.first.text}'),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
