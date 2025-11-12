import 'package:flutter/material.dart';

import '../models/exam_model.dart';
import '../widgets/exam_card.dart';
import 'exam_detail_screen.dart';

class ExamListScreen extends StatelessWidget {
  ExamListScreen({super.key});

  final String indexNumber = '211579';

  final List<Exam> _exams = [
    Exam(
      subject: 'Дискретна математика',
      dateTime: DateTime(2025, 1, 12, 9, 0),
      rooms: ['117', '138'],
    ),
    Exam(
      subject: 'Објектно ориентирано програмирање',
      dateTime: DateTime(2025, 2, 5, 11, 0),
      rooms: ['215'],
    ),
    Exam(
      subject: 'Алгоритми и структури на податоци',
      dateTime: DateTime(2025, 3, 1, 8, 30),
      rooms: ['Lab 2', 'Lab 3'],
    ),
    Exam(
      subject: 'Бази на податоци',
      dateTime: DateTime(2025, 4, 15, 10, 30),
      rooms: ['Lab2'],
    ),
    Exam(
      subject: 'Оперативни системи',
      dateTime: DateTime(2025, 6, 20, 9, 0),
      rooms: ['117'],
    ),
    Exam(
      subject: 'Компјутерски мрежи',
      dateTime: DateTime(2025, 12, 10, 9, 0),
      rooms: ['138'],
    ),
    Exam(
      subject: 'Веб програмирање',
      dateTime: DateTime(2025, 12, 18, 12, 30),
      rooms: ['200AB'],
    ),
    Exam(
      subject: 'Мобилни апликации',
      dateTime: DateTime(2026, 1, 8, 11, 0),
      rooms: ['200A'],
    ),
    Exam(
      subject: 'Софтверско инженерство',
      dateTime: DateTime(2026, 1, 20, 13, 0),
      rooms: ['138'],
    ),
    Exam(
      subject: 'Вештачка интелигенција',
      dateTime: DateTime(2026, 2, 5, 10, 0),
      rooms: ['117', '215'],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final List<Exam> exams = List<Exam>.of(_exams)
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('Распоред за испити - $indexNumber'),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemBuilder: (context, index) {
                final exam = exams[index];
                return ExamCard(
                  exam: exam,
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => ExamDetailScreen(exam: exam),
                      ),
                    );
                  },
                );
              },
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemCount: exams.length,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: Chip(
              avatar: CircleAvatar(
                backgroundColor: Theme.of(context).colorScheme.primary,
                child: Text(
                  exams.length.toString(),
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12
                  ),
                ),
              ),
              label: const Text('Вкупно испити'),
              backgroundColor:
              Theme.of(context).colorScheme.primaryContainer.withOpacity(0.6),
            ),
          ),
        ],
      ),
    );
  }
}