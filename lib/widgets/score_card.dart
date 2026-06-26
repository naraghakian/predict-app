import 'package:flutter/material.dart';

class ScoreCard extends StatelessWidget {
  final String title;
  final int points;

  const ScoreCard({super.key, required this.title, required this.points});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Builder(builder: (context) {
              final base = Theme.of(context).colorScheme.secondary;
              final val = base.toARGB32();
              final r = (val >> 16) & 0xFF;
              final g = (val >> 8) & 0xFF;
              final b = val & 0xFF;
              final bg = Color.fromARGB((0.15 * 255).round(), r, g, b);
              return Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: bg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.star, color: base),
              );
            }),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.bodySmall),
                const SizedBox(height: 6),
                Text('$points pts', style: Theme.of(context).textTheme.titleLarge),
              ],
            )
          ],
        ),
      ),
    );
  }
}
