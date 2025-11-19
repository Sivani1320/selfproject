import 'package:daymate/home.dart';
import 'package:flutter/material.dart';
import 'bmi.dart';
import 'weather.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  String healthHabitAdvice(double bmi) {
    if (bmi < 18.5) {
      return "Your BMI indicates you are underweight.\n\n• Eat nutrient-rich foods\n• Add more protein\n• Do strength training\n• Don’t skip meals";
    } else if (bmi >= 18.5 && bmi < 24.9) {
      return "Your BMI is normal.\n\n• Maintain a balanced diet\n• Continue regular exercise\n• Track your water intake\n• Sleep at least 7 hours";
    } else if (bmi >= 25 && bmi < 29.9) {
      return "Your BMI indicates overweight.\n\n• Reduce sugar & fried food\n• Walk 30 minutes daily\n• Drink more water\n• Eat more fruits/vegetables";
    } else {
      return "Your BMI indicates obesity.\n\n• Start low-impact exercise\n• Follow a calorie-deficit diet\n• Avoid junk food fully\n• Consult a nutritionist if possible";
    }
  }

  String agricultureAdvice(String weather) {
    weather = weather.toLowerCase();

    if (weather.contains("rain")) {
      return "🌧 Rainy Weather Advice:\n• Avoid irrigation\n• Protect crops from excess water\n• Check for fungal diseases\n• Store harvested grains safely";
    } else if (weather.contains("sun") || weather.contains("clear")) {
      return "☀ Sunny Weather Advice:\n• Increase irrigation\n• Mulch soil to reduce water loss\n• Provide shade for seedlings\n• Water plants early morning";
    } else if (weather.contains("cloud")) {
      return "☁ Cloudy Weather Advice:\n• Reduce irrigation\n• Good time for fertilizer application\n• Check soil moisture regularly";
    } else if (weather.contains("storm") || weather.contains("thunder")) {
      return "⛈ Stormy Weather Advice:\n• Secure greenhouses or sheds\n• Avoid pesticide spraying\n• Support weak plants\n• Keep animals indoors";
    } else {
      return "🌱 General Agriculture Advice:\n• Maintain soil moisture\n• Inspect crops daily\n• Follow seasonal farming practices";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: const Color.fromARGB(255, 255, 243, 247),
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(
              color: Color.fromARGB(255, 176, 119, 135),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundColor: Color.fromARGB(255, 112, 51, 68),
                  child: Icon(Icons.person, color: Colors.white, size: 50),
                ),
                // SizedBox(height: 10),
                Text(
                  "Name",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.person, color: Colors.pink),
            title: const Text('Home'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Home()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.person, color: Colors.pink),
            title: const Text('Account'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Account()),
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.favorite, color: Colors.pink),
            title: Text("Health Habit Tracker"),
            onTap: () {
              double bmi = BMICalculatorPage.latestBMI ?? 0;

              if (bmi == 0) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Please calculate your BMI first!")),
                );
                return;
              }

              String advice = healthHabitAdvice(bmi);

              Navigator.pop(context);

              showDialog(
                context: context,
                builder: (dialogContext) => AlertDialog(
                  title: Text("Health Habit Advice"),
                  content: Text(advice),
                  actions: [
                    TextButton(
                      onPressed: () {
                        Navigator.pop(dialogContext); // closes only the dialog
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const BMICalculatorPage(),
                          ),
                        );
                      },
                      child: Text("OK"),
                    ),
                  ],
                ),
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.agriculture, color: Colors.pink),
            title: Text("Agriculture Helper"),
            onTap: () {
              String weather = WeatherPage.latestWeatherDescription ?? "";

              if (weather.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      "Please open Weather page to fetch weather first!",
                    ),
                  ),
                );
                return;
              }

              String advice = agricultureAdvice(weather);

              Navigator.pop(context);

              showDialog(
                context: context,
                builder: (dialogContext) => AlertDialog(
                  title: Text("Agriculture Advice"),
                  content: Text(advice),
                  actions: [
                    TextButton(
                      onPressed: () {
                        Navigator.pop(dialogContext);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const WeatherPage(),
                          ),
                        );
                      },
                      child: Text("OK"),
                    ),
                  ],
                ),
              );
            },
          ),

          ListTile(
            leading: const Icon(Icons.lock, color: Colors.pink),
            title: const Text('Privacy'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Privacy()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.notifications, color: Colors.pink),
            title: const Text('Notifications'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Notif()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.accessibility, color: Colors.pink),
            title: const Text('Accessbility'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Access()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.language, color: Colors.pink),
            title: const Text('Language'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Langu()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.settings, color: Colors.pink),
            title: const Text('Settings'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Settings()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.help_outline, color: Colors.pink),
            title: const Text('Help and Feedback'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Help()),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Account extends StatelessWidget {
  const Account({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 176, 119, 135),
        title: Text('Account'),
        centerTitle: true,
      ),
      body: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Column(
            children: [
              SizedBox(height: 20),
              CircleAvatar(radius: 80, child: Icon(Icons.person, size: 80)),
              SizedBox(height: 20),
              Text('Name', style: TextStyle(fontSize: 40)),
            ],
          ),
        ],
      ),
    );
  }
}

class Privacy extends StatelessWidget {
  const Privacy({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold();
  }
}

class Notif extends StatelessWidget {
  const Notif({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold();
  }
}

class Access extends StatelessWidget {
  const Access({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold();
  }
}

class Langu extends StatelessWidget {
  const Langu({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold();
  }
}

class Settings extends StatelessWidget {
  const Settings({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold();
  }
}

class Help extends StatelessWidget {
  const Help({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold();
  }
}
