import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

import '../models/study_session.dart';
import 'user_prefs.dart';

class NotificationService {
  NotificationService._();

  static const _permissionAskedKey = 'notification_permission_asked';
  static const _permissionGrantedKey = 'notification_permission_granted';
  static final _plugin = FlutterLocalNotificationsPlugin();
  static Future<bool>? _initialization;
  static Future<bool>? _timezoneInitialization;

  static int notificationIdFor(String sessionId) {
    var hash = 0x811c9dc5;
    for (final codeUnit in sessionId.codeUnits) {
      hash = ((hash ^ codeUnit) * 0x01000193) & 0x7fffffff;
    }
    return hash;
  }

  static Future<bool> requestPermissionIfNeeded() async {
    try {
      if (!await _initializePlugin()) return false;
      final prefs = await SharedPreferences.getInstance();
      if (prefs.getBool(_permissionAskedKey) == true) {
        final android = _plugin
            .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin
            >();
        final currentlyEnabled = await android?.areNotificationsEnabled();
        if (currentlyEnabled != null) {
          await prefs.setBool(_permissionGrantedKey, currentlyEnabled);
          return currentlyEnabled;
        }
        return prefs.getBool(_permissionGrantedKey) ?? false;
      }

      final android = _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();
      final ios = _plugin
          .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin
          >();
      final granted = android != null
          ? await android.requestNotificationsPermission() ?? false
          : ios != null
          ? await ios.requestPermissions(
                  alert: true,
                  badge: true,
                  sound: true,
                ) ??
                false
          : true;

      await prefs.setBool(_permissionAskedKey, true);
      await prefs.setBool(_permissionGrantedKey, granted);
      return granted;
    } on Object catch (error, stackTrace) {
      _logFailure('request notification permission', error, stackTrace);
      return false;
    }
  }

  static Future<bool> scheduleSession(StudySession session) async {
    if (session.isCompleted || !session.startTime.isAfter(DateTime.now())) {
      await cancelSession(session.id);
      return false;
    }
    if (!await UserPrefs.areRemindersEnabled()) {
      await cancelSession(session.id);
      return false;
    }
    if (!await requestPermissionIfNeeded()) return false;
    if (!await _initializeTimeZone()) return false;
    if (!session.startTime.isAfter(DateTime.now())) {
      await cancelSession(session.id);
      return false;
    }

    return _runSafely('schedule reminder', () async {
      await _plugin.zonedSchedule(
        notificationIdFor(session.id),
        'Study session starting',
        session.title,
        tz.TZDateTime(
          tz.local,
          session.startTime.year,
          session.startTime.month,
          session.startTime.day,
          session.startTime.hour,
          session.startTime.minute,
        ),
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'study_session_reminders',
            'Study session reminders',
            channelDescription: 'Reminders for scheduled study sessions.',
            importance: Importance.defaultImportance,
            priority: Priority.defaultPriority,
          ),
          iOS: DarwinNotificationDetails(),
        ),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        payload: session.id,
      );
      return true;
    });
  }

  static Future<bool> cancelSession(String sessionId) async {
    if (!await _initializePlugin()) return false;
    return _runSafely('cancel reminder', () async {
      await _plugin.cancel(notificationIdFor(sessionId));
      return true;
    });
  }

  static Future<bool> syncSessions(Iterable<StudySession> sessions) async {
    var succeeded = true;
    for (final session in sessions) {
      if (session.isCompleted ||
          !session.startTime.isAfter(DateTime.now()) ||
          !await UserPrefs.areRemindersEnabled()) {
        succeeded = await cancelSession(session.id) && succeeded;
      } else {
        succeeded = await scheduleSession(session) && succeeded;
      }
    }
    return succeeded;
  }

  static Future<bool> _initializePlugin() =>
      _initialization ??= _runSafely('initialize notifications', () async {
        final initialized = await _plugin.initialize(
          const InitializationSettings(
            android: AndroidInitializationSettings('ic_launcher'),
            iOS: DarwinInitializationSettings(
              requestAlertPermission: false,
              requestBadgePermission: false,
              requestSoundPermission: false,
            ),
          ),
        );
        return initialized ?? true;
      });

  static Future<bool> _initializeTimeZone() =>
      _timezoneInitialization ??= _runSafely('load device time zone', () async {
        tz_data.initializeTimeZones();
        final timezone = await FlutterTimezone.getLocalTimezone();
        tz.setLocalLocation(tz.getLocation(timezone.identifier));
        return true;
      });

  static Future<bool> _runSafely(
    String operation,
    Future<bool> Function() action,
  ) async {
    try {
      return await action();
    } on Object catch (error, stackTrace) {
      _logFailure(operation, error, stackTrace);
      return false;
    }
  }

  static void _logFailure(
    String operation,
    Object error,
    StackTrace stackTrace,
  ) {
    debugPrint('Unable to $operation: $error\n$stackTrace');
  }
}
