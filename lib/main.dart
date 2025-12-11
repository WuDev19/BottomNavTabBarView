import 'package:bottomnavtabbarview/FavoriteScreen.dart';
import 'package:bottomnavtabbarview/HomeScreen.dart';
import 'package:bottomnavtabbarview/ProfileScreen.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with SingleTickerProviderStateMixin {
  late final List<Widget> _screen;
  late final List<BottomNavigationBarItem> _bottomItem;
  var _currentIndex = 0;
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _screen = [HomeScreen(), FavoriteScreen(), ProfileScreen()];
    _bottomItem = [
      BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
      BottomNavigationBarItem(
        icon: Icon(Icons.heart_broken),
        label: "Favorite",
      ),
      BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
    ];
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(listenerSwipe);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BottomNavigation TabBarView Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: TabBarView(
          controller: _tabController,
          dragStartBehavior: DragStartBehavior.down,
          children: _screen,
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex,
          items: _bottomItem,
          selectedItemColor: Colors.blue,
          showUnselectedLabels: false,
          onTap: (index) {
            //co the dung bloc de toi uu khi rebuild
            setState(() {
              _currentIndex = index;
              _tabController.animateTo(
                _currentIndex,
                curve: Curves.bounceIn,
                duration: Duration(milliseconds: 500),
              );
            });
          },
        ),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
    _tabController.removeListener(listenerSwipe);
  }

  void listenerSwipe() {
    setState(() {
      _currentIndex = _tabController.index;
    });
  }

}
