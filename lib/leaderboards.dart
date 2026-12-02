import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import 'dbHelper.dart';


class Leaderboard extends StatefulWidget {
  const  Leaderboard({super.key});

  @override
  State<Leaderboard> createState() => LeaderboardState();
}

class LeaderboardState extends State<Leaderboard> {

  List<QueryDocumentSnapshot> easyLeaderboard = [];
  List<QueryDocumentSnapshot> mediumLeaderboard = [];
  List<QueryDocumentSnapshot> hardLeaderboard = [];

  Future<void> loadLeaderboards() async {
    final easy = await DbHelper().getLeaderboard("Easy");
    final medium = await DbHelper().getLeaderboard("Medium");
    final hard = await DbHelper().getLeaderboard("Hard");

    if(!mounted) return;

    setState(() {
      easyLeaderboard = easy.docs;
      mediumLeaderboard = medium.docs;
      hardLeaderboard = hard.docs;
    });
  }

  @override
  void initState(){
    super.initState();
    loadLeaderboards();

  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text("Leaderboard", style: TextStyle(fontFamily: 'Pix')),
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
          ListView(
            children: [
              for (int i = 0; i < easyLeaderboard.length; i++) 
                ListTile(
                  leading: Text('${i+1}', style: TextStyle(fontFamily: 'Pix')),
                  title: Text('${easyLeaderboard[i].get('name')}', style: TextStyle(fontFamily: 'Pix')),
                  trailing: Text('${easyLeaderboard[i].get('easyHighScore')}', style: TextStyle(fontFamily: 'Pix')),
                ),
            ],
          ),
          ListView(
            children: [
              for (int i = 0; i < mediumLeaderboard.length; i++) 
                ListTile(
                  leading: Text('${i+1}', style: TextStyle(fontFamily: 'Pix')),
                  title: Text('${mediumLeaderboard[i].get('name')}', style: TextStyle(fontFamily: 'Pix')),
                  trailing: Text('${mediumLeaderboard[i].get('mediumHighScore')}', style: TextStyle(fontFamily: 'Pix')),
                ),
            ],
          ),
          ListView(
            children: [
              for (int i = 0; i < hardLeaderboard.length; i++) 
                ListTile(
                  leading: Text('${i+1}', style: TextStyle(fontFamily: 'Pix')),
                  title: Text('${hardLeaderboard[i].get('name')}', style: TextStyle(fontFamily: 'Pix')),
                  trailing: Text('${hardLeaderboard[i].get('hardHighScore')}', style: TextStyle(fontFamily: 'Pix')),
                ),
            ],
          ),
        ],)
      ),
    );
  }
}
