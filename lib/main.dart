import 'package:flutter/material.dart';
import 'package:flutter_pertemuan_4/page/beranda_page.dart';
import 'package:flutter_pertemuan_4/page/profile_page.dart';
import 'package:flutter_pertemuan_4/page/dashboard_page.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int currentPage = 0;

  String savedSummary = '';
  List<Map<String, String>> savedExperiences = [];

  void _onSave(String summary, List<Map<String, String>> experiences) {
    setState(() {
      savedSummary = summary;
      savedExperiences = experiences;
    });
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> _page = [
      BerandaPage(onSave: _onSave),
      ProfilePage(
        summary: savedSummary,
        experiences: savedExperiences,
      ),
      DashboardPage(),
    ];

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: Scaffold(
        body: _page[currentPage],
        bottomNavigationBar: SalomonBottomBar(
          currentIndex: currentPage,
          onTap: (i) => setState(() => currentPage = i),
          items: [
            SalomonBottomBarItem(
              icon: Icon(Icons.home),
              title: Text("Beranda"),
              selectedColor: Colors.blue,
            ),
            SalomonBottomBarItem(
              icon: Icon(Icons.person),
              title: Text("Profile"),
              selectedColor: Colors.blue,
            ),
            SalomonBottomBarItem(
              icon: Icon(Icons.dashboard),
              title: Text("Dashboard"),
              selectedColor: Colors.blue,
            ),
          ],
        ),
      ),
    );
  }
}