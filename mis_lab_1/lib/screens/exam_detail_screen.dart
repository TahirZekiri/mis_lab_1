import 'package:flutter/material.dart';

import '../models/exam_model.dart';

class ExamDetailScreen extends StatelessWidget {
  const ExamDetailScreen({super.key, required this.exam});

  final Exam exam;

  @override
  Widget build(BuildContext context) {
    final Duration difference = exam.dateTime.difference(DateTime.now());
    final bool isPast = difference.isNegative;
    final Duration absoluteDifference = difference.abs();
    final int days = absoluteDifference.inDays;
    final int hours = absoluteDifference.inHours.remainder(24);

    final String remainingLabel = '$days дена, $hours часа';

    return Scaffold(
      appBar: AppBar(
        title: Text(
          exam.subject,
          style: Theme.of(context).textTheme.titleSmall,
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            color: isPast
                ? Theme.of(context).colorScheme.errorContainer.withOpacity(0.2)
                : Theme.of(context)
                .colorScheme
                .primaryContainer
                .withOpacity(0.5),
            elevation: 0,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isPast ? 'Испитот е веќе одржан.' : 'Преостанува до испитот:',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    isPast
                        ? 'Поминаа $remainingLabel од одржувањето.'
                        : remainingLabel,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            elevation: 2,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 6),
                  _DetailRow(
                    icon: Icons.calendar_month,
                    label: 'Датум',
                    value: exam.dateTime.toString(),
                  ),
                  const SizedBox(height: 12),
                  _DetailRow(
                    icon: Icons.access_time,
                    label: 'Време',
                    value: exam.dateTime.toString(),
                  ),
                  const SizedBox(height: 12),
                  _DetailRow(
                    icon: Icons.meeting_room,
                    label: 'Простории',
                    value: exam.rooms.join(', '),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Theme.of(context).colorScheme.primary),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: Theme.of(context)
                    .textTheme
                    .labelLarge
                    ?.copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

