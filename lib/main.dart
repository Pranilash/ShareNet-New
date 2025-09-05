import 'package:flutter/material.dart';
import 'screens/onboarding_screen.dart';
import 'screens/notifications_screen.dart';
import 'screens/favorites_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/feedback_screen.dart';
import 'screens/self_chat_screen.dart';
import 'src/screens/home_screen.dart';
import 'src/screens/feed_screen.dart';
import 'src/screens/chat_screen.dart';
import 'src/screens/profile_screen.dart';
import 'src/screens/login_screen.dart';

void main() {
  runApp(ShareNetApp());
}

class ShareNetApp extends StatefulWidget {
  @override
  State<ShareNetApp> createState() => _ShareNetAppState();
}

class _ShareNetAppState extends State<ShareNetApp> {
  ThemeMode _themeMode = ThemeMode.system;
  static bool _onboardingSeen = false;

  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    });
  }
  void _setOnboardingSeen() {
    setState(() {
      _onboardingSeen = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ShareNet',
      theme: ThemeData(
        brightness: Brightness.light,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue, brightness: Brightness.dark),
        useMaterial3: true,
      ),
      themeMode: _themeMode,
      initialRoute: !_onboardingSeen ? '/onboarding' : '/login',
      routes: {
        '/onboarding': (context) => OnboardingScreen(onFinish: () {
          _setOnboardingSeen();
          Navigator.pushReplacementNamed(context, '/login');
        }),
        '/login': (context) => LoginScreen(),
        '/notifications': (context) => NotificationsScreen(),
        '/favorites': (context) => FavoritesScreen(),
        '/settings': (context) => SettingsScreen(),
        '/feedback': (context) => FeedbackScreen(),
        '/selfchat': (context) => SelfChatScreen(),
        '/home': (context) => HomeScreen(),
        '/feed': (context) => FeedScreen(),
        '/chat': (context) => ChatScreen(),
        '/profile': (context) => ProfileScreen(onThemeChanged: (mode) => setState(() => _themeMode = mode), themeMode: _themeMode),
      },
    );
  }

  int _getCurrentIndex(BuildContext context) {
    final route = ModalRoute.of(context)?.settings.name;
    switch (route) {
      case '/home':
        return 0;
      case '/notifications':
        return 1;
      case '/feed':
        return 2;
      case '/chat':
        return 3;
      case '/profile':
        return 4;
      default:
        return 0;
    }
  }

  void _onTabTapped(BuildContext context, int index) {
    switch (index) {
      case 0:
        Navigator.pushReplacementNamed(context, '/home');
        break;
      case 1:
        Navigator.pushReplacementNamed(context, '/notifications');
        break;
      case 2:
        Navigator.pushReplacementNamed(context, '/feed');
        break;
      case 3:
        Navigator.pushReplacementNamed(context, '/chat');
        break;
      case 4:
        Navigator.pushReplacementNamed(context, '/profile');
        break;
    }
  }
}

class MainNavigation extends StatefulWidget {
  final Function(ThemeMode) onToggleTheme;
  final ThemeMode themeMode;
  MainNavigation({Key? key, required this.onToggleTheme, required this.themeMode}) : super(key: key);

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;

  List<Widget> get _screens => <Widget>[
    HomeScreen(),
    FeedScreen(),
    ChatScreen(),
    ProfileScreen(onThemeChanged: widget.onToggleTheme, themeMode: widget.themeMode),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('ShareNet'),
        actions: [
          IconButton(
            icon: Icon(widget.themeMode == ThemeMode.dark ? Icons.wb_sunny : Icons.nightlight_round),
            tooltip: 'Toggle Dark/Light Mode',
            onPressed: () {
              widget.onToggleTheme(widget.themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark);
            },
          ),
        ],
      ),
  body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.dynamic_feed),
            label: 'Feed',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat),
            label: 'Chat',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }
}
