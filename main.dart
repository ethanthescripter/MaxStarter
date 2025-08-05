import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(MaxStartApp());
}

class MaxStartApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MaxStart',
      theme: ThemeData(
        primarySwatch: Colors.pink,
        brightness: Brightness.dark,
      ),
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    SkincarePage(),
    GymTrackerPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('MaxStart'),
      ),
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.pinkAccent,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.spa), label: 'Skincare'),
          BottomNavigationBarItem(icon: Icon(Icons.fitness_center), label: 'Gym'),
        ],
      ),
    );
  }
}

class SkincarePage extends StatefulWidget {
  @override
  _SkincarePageState createState() => _SkincarePageState();
}

class _SkincarePageState extends State<SkincarePage> {
  Map<String, bool> _skincareTasks = {
    'Cleanser': false,
    'Moisturizer': false,
    'Sunscreen': false,
  };

  @override
  void initState() {
    super.initState();
    _loadSkincarePrefs();
  }

  _loadSkincarePrefs() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _skincareTasks.keys.forEach((task) {
        _skincareTasks[task] = prefs.getBool('skincare_$task') ?? false;
      });
    });
  }

  _toggleTask(String task, bool? value) async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _skincareTasks[task] = value ?? false;
    });
    await prefs.setBool('skincare_$task', value ?? false);
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: _skincareTasks.keys.map((task) {
        return CheckboxListTile(
          title: Text(task),
          value: _skincareTasks[task],
          onChanged: (val) => _toggleTask(task, val),
        );
      }).toList(),
    );
  }
}

class GymTrackerPage extends StatefulWidget {
  @override
  _GymTrackerPageState createState() => _GymTrackerPageState();
}

class _GymTrackerPageState extends State<GymTrackerPage> {
  Map<String, bool> _gymTasks = {
    'Whey Protein': false,
    'Creatine': false,
    'Pre-Workout': false,
  };

  @override
  void initState() {
    super.initState();
    _loadGymPrefs();
  }

  _loadGymPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _gymTasks.keys.forEach((task) {
        _gymTasks[task] = prefs.getBool('gym_$task') ?? false;
      });
    });
  }

  _toggleTask(String task, bool? value) async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _gymTasks[task] = value ?? false;
    });
    await prefs.setBool('gym_$task', value ?? false);
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: _gymTasks.keys.map((task) {
        return CheckboxListTile(
          title: Text(task),
          value: _gymTasks[task],
          onChanged: (val) => _toggleTask(task, val),
        );
      }).toList(),
    );
  }
}
