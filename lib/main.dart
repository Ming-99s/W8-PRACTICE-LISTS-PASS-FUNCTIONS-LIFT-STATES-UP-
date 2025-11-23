import 'EXERCISE-3/data/profile_data.dart';
import 'package:flutter/material.dart';
import 'EXERCISE-1/ex_1_start.dart';
import 'EXERCISE-2/main.dart';
import 'EXERCISE-3/ui/screens/profile.dart';
import 'EXERCISE-4/main.dart';

enum PageType { TemperatureApp, ProfileApp, Ex1, FavList }

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  PageType selectedPage = PageType.TemperatureApp;
  bool isClick = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Stack(
          children: [
            isClick
                ? _buildPage()
                : SafeArea(
                    child: Container(
                      padding: EdgeInsets.all(15),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _menuButton('Ex1', PageType.Ex1),
                          _menuButton('TemperatureApp', PageType.TemperatureApp),
                          _menuButton('ProfileApp', PageType.ProfileApp),
                          _menuButton('FavList', PageType.FavList),
                        ],
                      ),
                    ),
                  ),

            Positioned(
              bottom: 20,
              right: 20,
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    isClick = false; 
                  });
                },
                child: Container(
                  padding: EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.refresh, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // PAGE SELECTOR
  Widget _buildPage() {
    switch (selectedPage) {
      case PageType.TemperatureApp:
        return TemperatureApp();
      case PageType.ProfileApp:
        return ProfileApp(profileInfo: ronanProfile);
      case PageType.Ex1:
        return Ex1();
      case PageType.FavList:
        return FavList();
    }
  }

  // BUTTON
  Widget _menuButton(String pageName, PageType page) {
    return 
    
    Container(
      margin: EdgeInsets.symmetric(vertical: 5),
      decoration: BoxDecoration(
        color: Colors.blue,
        borderRadius: BorderRadius.circular(10)
      ),
      child: GestureDetector(
        onTap: () {
          setState(() {
            isClick = true;
            selectedPage = page;
          });
        },
        child: Container(padding: EdgeInsets.all(10), child: Text(pageName,style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Colors.white),)),
      ),
    );
  }
}
