import 'package:flutter/material.dart';
import '../models/dummy.dart';

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Leaderboard')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: sampleLeaderboard.length,
        itemBuilder: (context, idx) {
          final e = sampleLeaderboard[idx];
          return Card(
            child: ListTile(
              leading: CircleAvatar(child: Text('${idx + 1}')),
              title: Text(e.user),
              trailing: Text('${e.points} pts'),
            ),
          );
        },
      ),
    );
  }
}
