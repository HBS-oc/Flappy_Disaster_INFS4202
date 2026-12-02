import 'package:flutter/material.dart';

import 'dbHelper.dart';

class Leaderboard extends StatelessWidget {
  const Leaderboard({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text("Leaderboard"),
          centerTitle: true,
          bottom: TabBar(
            tabs: [
              Tab(text: "Easy"),
              Tab(text: "Medium"),
              Tab(text: "Hard"),
            ],
          ),
        ),
        body: TabBarView(children: [
          Center(child: Text("Easy Leaderboard")),
          Center(child: Text("Medium Leaderboard")),
          Center(child: Text("Hard Leaderboard")),
        ],)
      ),
    );
  }
}
