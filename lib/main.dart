import 'package:bottomnavtabbarview/FavoriteScreen.dart';
import 'package:bottomnavtabbarview/HomeScreen.dart';
import 'package:bottomnavtabbarview/ProfileScreen.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

//phai with voi cai nay de su dung tabcontroller cho tabbarview
class _MyAppState extends State<MyApp> with SingleTickerProviderStateMixin {
  late final List<Widget> _screen;
  late final List<BottomNavigationBarItem> _bottomItem;
  var _currentIndex = 0;
  late final TabController _tabController;
  late final List<Tab> _tabs;

  @override
  void initState() {
    super.initState();
    _screen = [HomeScreen(), FavoriteScreen(), ProfileScreen()];
    _bottomItem = [
      BottomNavigationBarItem(icon: const Icon(Icons.home), label: "Home"),
      BottomNavigationBarItem(
        icon: const Icon(Icons.heart_broken),
        label: "Favorite",
      ),
      BottomNavigationBarItem(icon: const Icon(Icons.person), label: "Profile"),
    ];
    _tabs = [Tab(text: "Home"), Tab(text: "Favorite"), Tab(text: "Profile")];
    _tabController = TabController(
      length: 3,
      vsync: this,
    ); //lien ket cung mot controller de dong nhat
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
      home: Builder(
        builder: (context) {
          return Scaffold(
            appBar: AppBar(
              title: Text("Demo"),
              actions: [
                InkWell(
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Snack Bar"), showCloseIcon: true),
                    );
                  },
                  child: Container(
                    margin: EdgeInsets.only(right: 10),
                    child: Icon(Icons.place),
                  ),
                ),
                InkWell(
                  onTap: () {
                    //show dialog cần navigator để đặt dialog vào overlay, nghia la muon show dialog thi phai co navigator de push
                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: Text("Demo"),
                          content: Text("Alert Dialog"),
                          actions: [
                            ElevatedButton.icon(
                              onPressed: () {
                                Navigator.of(
                                  context,
                                ).pop(); //chi can pop la xong
                              },
                              label: Text("Press"),
                            ),
                          ],
                        );
                      },
                    );
                  },
                  child: Container(
                    margin: EdgeInsets.only(right: 10),
                    child: Icon(Icons.beach_access),
                  ),
                ),
              ],
              backgroundColor: Colors.cyanAccent,
              bottom: TabBar(
                //tab layout
                tabs: _tabs,
                controller: _tabController,
                dividerHeight: 0,
              ),
            ),
            body: TabBarView(
              //view pager
              controller: _tabController,
              // ngay khi chạm thì sẽ xử lý drag ngay, còn start là khi kéo nhẹ mới bắt đầu xử lý
              children: _screen,
            ),
            bottomNavigationBar: BottomNavigationBar(
              currentIndex: _currentIndex,
              items: _bottomItem,
              selectedItemColor: Colors.blue,
              showUnselectedLabels: false,
              onTap: (index) {
                //co the dung bloc de toi uu khi rebuild
                print(index);
                setState(() {
                  _currentIndex = index;
                  _tabController.animateTo(
                    _currentIndex,
                    curve: Curves.bounceIn,
                    duration: Duration(milliseconds: 500),
                  ); //lien ket voi tabbar view
                });
              },
            ),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
    _tabController.removeListener(listenerSwipe);
  }

  // lien ket voi bottom nav
  void listenerSwipe() {
    setState(() {
      _currentIndex = _tabController.index;
    });
  }
}
