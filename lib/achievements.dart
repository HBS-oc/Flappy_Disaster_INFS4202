import 'package:flutter/material.dart';

import 'dbHelper.dart';

class Achievements extends StatefulWidget {
  final String playerName;

  const Achievements({super.key, required this.playerName});

  @override
  State<Achievements> createState() => AchievementState();
}

class AchievementState extends State<Achievements> {
  List achievements = [];

  Future<void> loadAchievements() async {
    final result = await DbHelper().getAchievements(widget.playerName);

    if (!mounted) return;

    setState(() {
      achievements = result;
    });
  }

  @override
  void initState() {
    super.initState();
    loadAchievements();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Achievements"), centerTitle: true),
      body: ListView(
        children: [
          ListTile(
            title: Text("Easy I", style: TextStyle(fontFamily: 'Pix')),
            subtitle: Text("Score 1 on Easy", style: TextStyle(fontFamily: 'Pix')),
            trailing: Icon(
              achievements.contains('easy1') ? Icons.check_circle : Icons.lock,
            ),
          ),
          ListTile(
            title: Text("Easy X", style: TextStyle(fontFamily: 'Pix')),
            subtitle: Text("Score 10 on Easy", style: TextStyle(fontFamily: 'Pix')),
            trailing: Icon(
              achievements.contains('easy10') ? Icons.check_circle : Icons.lock,
            ),
          ),
          ListTile(
            title: Text("Medium I", style: TextStyle(fontFamily: 'Pix')),
            subtitle: Text("Score 1 on Medium", style: TextStyle(fontFamily: 'Pix')),
            trailing: Icon(
              achievements.contains('medium1') ? Icons.check_circle : Icons.lock,
            ),
          ),
          ListTile(
            title: Text("Medium X", style: TextStyle(fontFamily: 'Pix')),
            subtitle: Text("Score 10 on Medium", style: TextStyle(fontFamily: 'Pix')),
            trailing: Icon(
              achievements.contains('medium10') ? Icons.check_circle : Icons.lock,
            ),
          ),
          ListTile(
            title: Text("Hard X", style: TextStyle(fontFamily: 'Pix')),
            subtitle: Text("Score 10 on Hard", style: TextStyle(fontFamily: 'Pix')),
            trailing: Icon(
              achievements.contains('Golden') ? Icons.check_circle : Icons.lock,
            ),
          ),
        ],
      ),
    );
  }
}
