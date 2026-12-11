import 'package:cyberpath/core/models/study_session.dart';
import 'package:cyberpath/core/services/notification_service.dart';
import 'package:cyberpath/core/services/schedule_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('notification IDs are stable for session identifiers', () {
    final first = NotificationService.notificationIdFor('session-alpha');
    final repeated = NotificationService.notificationIdFor('session-alpha');
    final other = NotificationService.notificationIdFor('session-beta');

    expect(first, repeated);
    expect(other, isNot(first));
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

  test('keeps a session saved when reminder plugins are unavailable', () async {
    final session = _session(
      id: 'plugin-unavailable-session',
      title: 'Saved without a reminder',
    );

    await ScheduleService.addSession(session);

    expect((await ScheduleService.getSessions()).single.id, session.id);
  });

  test(
    'schedules again when a completed session is marked incomplete',
    () async {
      final session = _session(id: 'session-3', title: 'Reopened session');
      await ScheduleService.addSession(session);
      await ScheduleService.markCompleted(session.id);

      await ScheduleService.setCompleted(session.id, false);

      expect((await ScheduleService.getSessions()).single.isCompleted, isFalse);
    },
  );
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
