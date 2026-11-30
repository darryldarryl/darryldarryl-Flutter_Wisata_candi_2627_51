import 'package:flutter/material.dart';
import 'package:flutter_wisata_candi_2627_51/screens/favorite_screen.dart';
import 'package:flutter_wisata_candi_2627_51/screens/home_screen.dart';
import 'package:flutter_wisata_candi_2627_51/screens/profile_screen.dart';
import 'package:flutter_wisata_candi_2627_51/screens/search_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  //TODO 1
  int _currentIndex = 0;
  final List<Widget> _children = [
    HomeScreen(),
    SearchScreen(),
    FavoriteScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //TODO 2
      body: _children[_currentIndex],
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          canvasColor: Colors.deepPurple[500]
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap:(value) {
            setState(() {
              _currentIndex = value;
            });
          },
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home, color: Colors.deepPurple[100]),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.search, color: Colors.deepPurple[100]),
              label: 'Search',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite, color: Colors.deepPurple[100]),
              label: 'Favorites',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person, color: Colors.deepPurple[100]),
              label: 'Profile',
            ),
          ],
          selectedItemColor: Colors.deepPurple[900],
          unselectedItemColor: Colors.deepPurple[100],
          showUnselectedLabels: true,
        )
      ),
    );
  }
}