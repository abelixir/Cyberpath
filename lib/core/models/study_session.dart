class StudySession {
  const StudySession({
    required this.id,
    required this.title,
    required this.startTime,
    required this.durationMinutes,
    this.topicId,
    this.isCompleted = false,
    this.notes,
  });

  final String id;
  final String title;
  final String? topicId;
  final DateTime startTime;
  final int durationMinutes;
  final bool isCompleted;
  final String? notes;

  DateTime get date => DateTime(startTime.year, startTime.month, startTime.day);

  DateTime get endTime => startTime.add(Duration(minutes: durationMinutes));

  factory StudySession.fromJson(Map<String, dynamic> json) {
    final id = json['id'];
    final title = json['title'];
    final topicId = json['topicId'];
    final startTimeValue = json['startTime'];
    final durationMinutes = json['durationMinutes'];
    final isCompleted = json['isCompleted'];
    final notes = json['notes'];
    final startTime = startTimeValue is String
        ? DateTime.tryParse(startTimeValue)
        : null;

    if (id is! String ||
        id.trim().isEmpty ||
        title is! String ||
        title.trim().isEmpty ||
        (topicId != null && topicId is! String) ||
        startTime == null ||
        durationMinutes is! int ||
        durationMinutes <= 0 ||
        isCompleted is! bool ||
        (notes != null && notes is! String)) {
      throw const FormatException('Invalid saved study session.');
    }

    return StudySession(
      id: id,
      title: title,
      topicId: topicId as String?,
      startTime: startTime,
      durationMinutes: durationMinutes,
      isCompleted: isCompleted,
      notes: notes as String?,
    );
  }

  Map<String, Object?> toJson() => {
    'id': id,
    'title': title,
    'topicId': topicId,
    'startTime': startTime.toIso8601String(),
    'durationMinutes': durationMinutes,
    'isCompleted': isCompleted,
    'notes': notes,
  };
}
