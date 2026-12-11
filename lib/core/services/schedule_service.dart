import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/study_session.dart';
import 'notification_service.dart';

class ScheduleService {
  ScheduleService._();

  static const _sessionsKey = 'study_sessions';

  static Future<List<StudySession>> getSessions() async {
    final prefs = await SharedPreferences.getInstance();
    final value = prefs.getString(_sessionsKey);
    if (value == null) return [];

    final decoded = jsonDecode(value);
    if (decoded is! List) {
      throw const FormatException('Saved study sessions must be a list.');
    }

    return decoded.map((session) {
      if (session is! Map<String, dynamic>) {
        throw const FormatException('Invalid saved study session.');
      }
      return StudySession.fromJson(session);
    }).toList();
  }

  static Future<bool> addSession(StudySession session) async {
    _validateSession(session);
    final sessions = await getSessions();
    if (sessions.any((saved) => saved.id == session.id)) {
      throw ArgumentError.value(session.id, 'id', 'Session already exists.');
    }
    sessions.add(session);
    await _saveSessions(sessions);
    return NotificationService.scheduleSession(session);
  }

  static Future<bool> updateSession(StudySession session) async {
    _validateSession(session);
    final sessions = await getSessions();
    final index = sessions.indexWhere((saved) => saved.id == session.id);
    if (index == -1) {
      throw ArgumentError.value(session.id, 'id', 'Session was not found.');
    }
    sessions[index] = session;
    await _saveSessions(sessions);
    return session.isCompleted
        ? NotificationService.cancelSession(session.id)
        : NotificationService.scheduleSession(session);
  }

  static Future<bool> deleteSession(String id) async {
    final sessions = await getSessions();
    final count = sessions.length;
    sessions.removeWhere((session) => session.id == id);
    if (sessions.length == count) {
      throw ArgumentError.value(id, 'id', 'Session was not found.');
    }
    await _saveSessions(sessions);
    return NotificationService.cancelSession(id);
  }

  static Future<bool> markCompleted(String id) => setCompleted(id, true);

  static Future<bool> setCompleted(String id, bool isCompleted) async {
    final sessions = await getSessions();
    final index = sessions.indexWhere((session) => session.id == id);
    if (index == -1) {
      throw ArgumentError.value(id, 'id', 'Session was not found.');
    }

    final session = sessions[index];
    sessions[index] = StudySession(
      id: session.id,
      title: session.title,
      topicId: session.topicId,
      startTime: session.startTime,
      durationMinutes: session.durationMinutes,
      isCompleted: isCompleted,
      notes: session.notes,
    );
    await _saveSessions(sessions);
    return isCompleted
        ? NotificationService.cancelSession(id)
        : NotificationService.scheduleSession(sessions[index]);
  }

  static Future<bool> syncReminders() async {
    final sessions = await getSessions();
    return NotificationService.syncSessions(sessions);
  }

  static Future<void> _saveSessions(List<StudySession> sessions) async {
    final prefs = await SharedPreferences.getInstance();
    final saved = await prefs.setString(
      _sessionsKey,
      jsonEncode(sessions.map((session) => session.toJson()).toList()),
    );
    if (!saved) {
      throw Exception('Unable to save study sessions.');
    }
  }

  static void _validateSession(StudySession session) {
    if (session.id.trim().isEmpty) {
      throw ArgumentError.value(session.id, 'id', 'Must not be empty.');
    }
    if (session.title.trim().isEmpty) {
      throw ArgumentError.value(session.title, 'title', 'Must not be empty.');
    }
    if (session.durationMinutes <= 0) {
      throw ArgumentError.value(
        session.durationMinutes,
        'durationMinutes',
        'Must be greater than zero.',
      );
    }
  }
}
