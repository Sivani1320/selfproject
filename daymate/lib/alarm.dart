import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:intl/intl.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

void main() {
  runApp(MaterialApp(home: AlarmPage()));
}

class AlarmPage extends StatefulWidget {
  const AlarmPage({super.key});

  @override
  State<AlarmPage> createState() => _AlarmPageState();
}

class _AlarmPageState extends State<AlarmPage> {
  late Timer _timer;
  String _currentTime = "";
  List<TimeOfDay> _alarms = [];

  final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  @override
  void initState() {
    super.initState();
    tz.initializeTimeZones(); // REQUIRED
    _updateTime();
    _loadAlarms();
    _initNotification();

    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      _updateTime();
    });
  }

  // -------------------------------------------------------
  // INITIALIZE NOTIFICATIONS
  // -------------------------------------------------------
  Future<void> _initNotification() async {
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const init = InitializationSettings(android: android);

    // Notification permissions
    await _notifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.requestNotificationsPermission();

    // Exact alarm permission
    await _notifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.requestExactAlarmsPermission();

    // Notification channel
    const channel = AndroidNotificationChannel(
      'alarm_channel',
      'Alarm Notifications',
      importance: Importance.max,
      playSound: true,
    );

    await _notifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(channel);

    await _notifications.initialize(init);
  }

  // -------------------------------------------------------
  // SCHEDULE ALARM
  // -------------------------------------------------------
  Future<void> _scheduleNotification(DateTime time, String message) async {
    int id = time.millisecondsSinceEpoch ~/ 1000; // unique ID

    await _notifications.zonedSchedule(
      id,
      "⏰ Alarm Reminder",
      message,
      tz.TZDateTime.from(time, tz.local),
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'alarm_channel',
          'Alarm Notifications',
          importance: Importance.max,
          priority: Priority.high,
          playSound: true,
        ),
      ),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.wallClockTime,
    );
  }

  // -------------------------------------------------------
  // TIME
  // -------------------------------------------------------
  void _updateTime() {
    setState(() {
      _currentTime = DateFormat('hh:mm:ss a').format(DateTime.now());
    });
  }

  // -------------------------------------------------------
  // SAVE & LOAD
  // -------------------------------------------------------
  Future<void> _saveAlarms() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setStringList(
      'alarms',
      _alarms
          .map((t) => jsonEncode({'hour': t.hour, 'minute': t.minute}))
          .toList(),
    );
  }

  Future<void> _loadAlarms() async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getStringList('alarms') ?? [];

    setState(() {
      _alarms = stored.map((s) {
        final data = jsonDecode(s);
        return TimeOfDay(hour: data['hour'], minute: data['minute']);
      }).toList();
    });
  }

  // -------------------------------------------------------
  // PICK TIME
  // -------------------------------------------------------
  Future<void> _setAlarm() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (picked == null) return;

    setState(() => _alarms.add(picked));
    await _saveAlarms();

    var now = DateTime.now();
    var schedule = DateTime(
      now.year,
      now.month,
      now.day,
      picked.hour,
      picked.minute,
    );

    if (schedule.isBefore(now)) {
      schedule = schedule.add(const Duration(days: 1));
    }

    await _scheduleNotification(schedule, "It's ${picked.format(context)}!");
  }

  void _deleteAlarm(int index) async {
    setState(() => _alarms.removeAt(index));
    await _saveAlarms();
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  // -------------------------------------------------------
  // UI
  // -------------------------------------------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Alarm App")),
      body: Column(
        children: [
          const SizedBox(height: 20),
          Text(
            _currentTime,
            style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          ElevatedButton(onPressed: _setAlarm, child: const Text("Set Alarm")),
          const SizedBox(height: 20),
          Expanded(
            child: ListView.builder(
              itemCount: _alarms.length,
              itemBuilder: (context, index) {
                final t = _alarms[index];
                return ListTile(
                  title: Text(
                    "${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}",
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () => _deleteAlarm(index),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
