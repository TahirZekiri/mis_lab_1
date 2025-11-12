class Exam {
  String subject;
  DateTime dateTime;
  List<String> rooms;

  Exam({
  required this.subject,
  required this.dateTime,
  required this.rooms,
  });

  bool get isPast => dateTime.isBefore(DateTime.now());

  String get formattedDate =>
      '${_twoDigits(dateTime.day)}.${_twoDigits(dateTime.month)}.${dateTime.year}';

  String get formattedTime =>
      '${_twoDigits(dateTime.hour)}:${_twoDigits(dateTime.minute)}';

  String _twoDigits(int value) => value.toString().padLeft(2, '0');
}