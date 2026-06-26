import 'package:cloud_firestore/cloud_firestore.dart';

class Choice {
  final String id;
  final String text;
  final int votes;

  Choice({required this.id, required this.text, this.votes = 0});
}

class Poll {
  final String id;
  final String question;
  final String description;
  final String category;
  final DateTime deadline;
  final int points;
  final List<Choice> choices;
  final bool confirmed;

  Poll({
    required this.id,
    required this.question,
    required this.description,
    required this.category,
    required this.deadline,
    required this.points,
    required this.choices,
    this.confirmed = false,
  });

  String get title => question;

  factory Poll.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? <String, dynamic>{};
    final rawChoices = data['choices'];
    final choices = rawChoices is List
        ? rawChoices
            .asMap()
            .entries
            .map(
              (entry) => Choice(
                id: 'c${entry.key + 1}',
                text: entry.value.toString(),
              ),
            )
            .toList()
        : <Choice>[];
    final rawDeadline = data['deadline'];
    final deadline = rawDeadline is Timestamp
        ? rawDeadline.toDate()
        : rawDeadline is DateTime
            ? rawDeadline
            : DateTime.now();

    return Poll(
      id: doc.id,
      question: (data['question'] ?? data['title'] ?? 'Untitled poll').toString(),
      description: (data['description'] ?? '').toString(),
      category: (data['category'] ?? 'General').toString(),
      deadline: deadline,
      points: (data['points'] as num?)?.toInt() ?? 0,
      choices: choices,
      confirmed: data['confirmed'] == true,
    );
  }
}

class LeaderboardEntry {
  final String user;
  final int points;

  LeaderboardEntry({required this.user, required this.points});
}

class UserProfile {
  final String name;
  final int points;

  UserProfile({required this.name, required this.points});
}

// Dummy data
final samplePolls = <Poll>[
  Poll(
    id: 'p1',
    question: 'Will Team A win the championship?',
    description: 'Predict whether Team A will beat Team B in the final match this Sunday.',
    category: 'Sports',
    deadline: DateTime.now().add(const Duration(hours: 20)),
    points: 100,
    choices: [
      Choice(id: 'c1', text: 'Yes', votes: 420),
      Choice(id: 'c2', text: 'No', votes: 380),
    ],
  ),
  Poll(
    id: 'p2',
    question: 'Will the stock close above 150?',
    description: 'Market prediction for ticker XYZ for today close.',
    category: 'Markets',
    deadline: DateTime.now().add(const Duration(hours: 5)),
    points: 75,
    choices: [
      Choice(id: 'c1', text: 'Above 150', votes: 120),
      Choice(id: 'c2', text: 'Below 150', votes: 240),
    ],
  ),
  Poll(
    id: 'p3',
    question: 'Who will win the Oscar for Best Picture?',
    description: 'Prediction for the upcoming Oscars ceremony.',
    category: 'Entertainment',
    deadline: DateTime.now().add(const Duration(days: 3)),
    points: 125,
    choices: [
      Choice(id: 'c1', text: 'Movie A', votes: 800),
      Choice(id: 'c2', text: 'Movie B', votes: 350),
      Choice(id: 'c3', text: 'Movie C', votes: 220),
    ],
  ),
];

final sampleLeaderboard = <LeaderboardEntry>[
  LeaderboardEntry(user: 'Alice', points: 1240),
  LeaderboardEntry(user: 'Bob', points: 980),
  LeaderboardEntry(user: 'You', points: 870),
  LeaderboardEntry(user: 'Dana', points: 760),
];

final sampleProfile = UserProfile(name: 'You', points: 870);
