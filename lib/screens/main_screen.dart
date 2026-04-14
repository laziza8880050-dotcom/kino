

import 'package:flutter/material.dart';
import 'package:kino/screens/home_screen.dart';
import 'package:kino/screens/kvadrat.dart';
import 'package:kino/screens/person.dart';
import 'package:kino/screens/refresh.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final List<Widget> pages = [HomeScreen(), Kvadrat(),Refresh() ,  Person(),];
  int currentPage = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: pages[currentPage],
      bottomNavigationBar: BottomNavigationBar(
        
        backgroundColor: Colors.black54,
        onTap: (value) {
          setState(() {
            currentPage = value;
          });
        },
        currentIndex: currentPage,
       
        items: [
          BottomNavigationBarItem(
backgroundColor: Colors.black,
            label: '',
            icon:Icon(Icons.home, color: Colors.amberAccent,)
          ),
          BottomNavigationBarItem(
            backgroundColor: Colors.black,
            label: '',
            icon: Icon(Icons.grid_view)
          ),
          BottomNavigationBarItem(
            backgroundColor: Colors.black,
            label: '',
            icon:Icon(Icons.refresh)
          ),
 BottomNavigationBarItem(
    backgroundColor: Colors.black,
            label: '',
            icon:Icon(Icons.person)
           
          ),


         
        ],
      ),);
}
}
