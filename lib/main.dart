import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/recipes_screen.dart';
import 'screens/favorites_screen.dart';
import 'screens/add_recipe_screen.dart';

void main() {
  runApp(const DishCoverApp());
}

// Topic: Stateless Widget
class DishCoverApp extends StatelessWidget {
  const DishCoverApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DishCover',
      debugShowCheckedModeBanner: false,
      // Topic: Colors & Theme
      theme: ThemeData(
        primarySwatch: Colors.red,
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.red,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),
      home: const MainScreen(),
    );
  }
}

// Topic: Stateful Widget
class MainScreen extends StatefulWidget {
  const MainScreen({Key? key}) : super(key: key);

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  // Topic: Managing Data List - List of screens
  final List<Widget> _screens = const [
    HomeScreen(),
    FavoritesScreen(),
    AddRecipeScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Display current screen based on selected index
      body: _screens[_currentIndex],
      
      // Topic: BottomNavigationBar (BottomAppBar)
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        // Topic: Passing Function as Parameter
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        // Topic: Icons
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add),
            label: 'Add Recipe',
          ),
        ],
      ),
    );
  }
}