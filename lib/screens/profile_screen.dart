import 'package:flutter/material.dart';
import '../models/dummy.dart';
import '../widgets/score_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(child: CircleAvatar(radius: 42, child: Text(sampleProfile.name[0]))),
          const SizedBox(height: 12),
          Center(child: Text(sampleProfile.name, style: Theme.of(context).textTheme.titleLarge)),
          const SizedBox(height: 16),
          ScoreCard(title: 'Points', points: sampleProfile.points),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('Prediction history', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                const Text('No history available (dummy)')
              ]),
            ),
          )
        ],
      ),
    );
  }
}
