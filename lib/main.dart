import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'pages/profile_page.dart';
import 'pages/settings_page.dart';

void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Mitigasi App",
      initialRoute: '/home',
      routes: {
        '/home': (context) => const MainTabController(index: 0),
        '/profile': (context) => const MainTabController(index: 1),
        '/settings': (context) => const MainTabController(index: 2),
      },
    );
  }
}
class MainTabController extends StatefulWidget {
  final int index;
  const MainTabController({super.key, required this.index});

  @override
  State<MainTabController> createState() => _MainTabControllerState();
}

class _MainTabControllerState extends State<MainTabController> {
  late int _currentIndex;

  final List<Widget> _pages = const [HomePage(), ProfilePage(), SettingsPage()];

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.index;
  }

  void _onTap(int newIndex) {
    setState(() => _currentIndex = newIndex);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) {
          if (i == 0) Navigator.pushNamed(context, '/home');
          if (i == 1) Navigator.pushNamed(context, '/profile');
          if (i == 2) Navigator.pushNamed(context, '/settings');
        },
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.black54,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profil"),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Setting"),
        ],
      ),
    );
  }
}
