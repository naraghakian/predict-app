import 'package:flutter/material.dart';
import '../models/dummy.dart';

class PollCard extends StatelessWidget {
  final Poll poll;
  final VoidCallback? onTap;

  const PollCard({super.key, required this.poll, this.onTap});

  @override
  Widget build(BuildContext context) {
    final remaining = poll.deadline.difference(DateTime.now());
    final remainingText = remaining.inHours > 24
        ? '${remaining.inDays}d ${remaining.inHours % 24}h'
        : '${remaining.inHours}h ${remaining.inMinutes % 60}m';

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(poll.question, style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 8),
                    Text(poll.description, maxLines: 2, overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.purple.shade50,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text('$remainingText left', style: const TextStyle(fontSize: 12)),
                        ),
                        const SizedBox(width: 8),
                        Text(poll.category, style: const TextStyle(fontSize: 12)),
                        const SizedBox(width: 8),
                        Text('${poll.points} pts', style: const TextStyle(fontSize: 12)),
                      ],
                    )
                  ],
                ),
              ),
              const SizedBox(width: 12),
              const Icon(Icons.chevron_right, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}
