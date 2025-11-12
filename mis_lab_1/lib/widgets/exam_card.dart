import 'package:flutter/material.dart';

import '../models/exam_model.dart';

class ExamCard extends StatelessWidget {
  const ExamCard({
    super.key,
    required this.exam,
    required this.onTap,
  });

  final Exam exam;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final bool isPast = exam.isPast;
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final Color cardColor = isPast
        ? colorScheme.surfaceVariant.withOpacity(0.6)
        : colorScheme.primaryContainer.withOpacity(0.6);

    return Card(
      color: cardColor,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      exam.subject,
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(fontWeight: FontWeight.w600),
                    ),
                  ),
                  Icon(
                    isPast ? Icons.check_circle : Icons.event_available,
                    color:
                    isPast ? colorScheme.secondary : colorScheme.primary,
                  )
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Icon(Icons.calendar_month,
                      size: 20, color: colorScheme.primary),
                  const SizedBox(width: 8),
                  Text(
                    exam.formattedDate,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(Icons.access_time, size: 20, color: colorScheme.primary),
                  const SizedBox(width: 8),
                  Text(
                    exam.formattedTime,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.meeting_room,
                      size: 20, color: colorScheme.primary),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      exam.rooms.join(', '),
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}