import 'package:daymate/alarm.dart';
import 'package:daymate/bmi.dart';
import 'package:daymate/todo.dart';
import 'package:daymate/weather.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int currentPageIndex = 0;

  final List<Widget> pages = const [
    AlarmPage(),
    WeatherPage(),
    BMICalculatorPage(),
    TodoPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentPageIndex],
      bottomNavigationBar: NavigationBar(
        onDestinationSelected: (int index) {
          setState(() {
            currentPageIndex = index;
          });
        },
        indicatorColor: const Color.fromARGB(255, 179, 78, 105),
        selectedIndex: currentPageIndex,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.access_time), label: 'ALARM'),
          NavigationDestination(icon: Icon(Icons.cloud), label: 'Weather'),
          NavigationDestination(icon: Icon(Icons.monitor_weight), label: 'BMI'),
          NavigationDestination(icon: Icon(Icons.list), label: 'TO DO'),
        ],
      ),
    );
  }
}
