import 'package:cyberpath/core/models/study_session.dart';
import 'package:cyberpath/core/services/schedule_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('adds and reads sessions from JSON storage', () async {
    final session = _session(
      id: 'session-1',
      title: 'Review network basics',
      topicId: 'types_of_cybersecurity',
      notes: 'Review the diagrams.',
    );

    await ScheduleService.addSession(session);

    final loaded = (await ScheduleService.getSessions()).single;
    expect(loaded.id, session.id);
    expect(loaded.title, session.title);
    expect(loaded.topicId, session.topicId);
    expect(loaded.startTime, session.startTime);
    expect(loaded.durationMinutes, session.durationMinutes);
    expect(loaded.notes, session.notes);
  });

  test('updates, completes, and deletes a session', () async {
    final session = _session(id: 'session-2', title: 'Original title');
    await ScheduleService.addSession(session);
    await ScheduleService.updateSession(
      _session(id: 'session-2', title: 'Updated title'),
    );
    await ScheduleService.markCompleted('session-2');

    final updated = (await ScheduleService.getSessions()).single;
    expect(updated.title, 'Updated title');
    expect(updated.isCompleted, isTrue);

    await ScheduleService.deleteSession('session-2');
    expect(await ScheduleService.getSessions(), isEmpty);
  });
}

StudySession _session({
  required String id,
  required String title,
  String? topicId,
  String? notes,
}) => StudySession(
  id: id,
  title: title,
  topicId: topicId,
  startTime: DateTime(2026, 12, 12, 18),
  durationMinutes: 45,
  notes: notes,
);
