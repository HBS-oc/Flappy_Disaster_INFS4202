import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/widgets.dart';

class DbHelper {
  final FirebaseFirestore db = FirebaseFirestore.instance;

  Future<void> updateHighScore(String name, String difficulty, int score) async {

    final player = db.collection('players').doc(name);
    final snapshot = await player.get();

      String field;

    if (difficulty == 'Easy') {
      field = 'easyHighScore';
    } else if (difficulty == 'Medium') {
      field = 'mediumHighScore';
    } else if (difficulty == 'Hard') {
      field = 'hardHighScore';
    } else {
      return;
    }

    if(!snapshot.exists){
      await player.set({
      'name': name,
      'easyHighScore': 0,
      'mediumHighScore': 0,
      'hardHighScore': 0,
      'selectedSkin': 'Default',
      'unlockedSkins': ['Default'],
      'achievements': [],
      field: score,
      });
    } else {
      int currentHighscore = snapshot.get(field);

      if(score > currentHighscore){
        await player.update({field: score});
      }
    }

  }

  Future<QuerySnapshot> getLeaderboard(String difficulty) async {
    
    String field;

    if (difficulty == 'Easy') {
      field = 'easyHighScore';
    } else if (difficulty == 'Medium') {
      field = 'mediumHighScore';
    } else if (difficulty == 'Hard') {
      field = 'hardHighScore';
    } else {
      field = '';
    }

    return await db.collection('players').orderBy(field, descending: true).limit(10).get();
  }

  Future<void> checkAchievements(
    String name, String difficulty, int score) async {

  final player = db.collection('players').doc(name);

  final snapshot = await player.get();

  List achievements = snapshot.get('achievements');

  if (difficulty == 'Easy') {
    if (score >= 1 && !achievements.contains('easy1')) {
      achievements.add('easy1');
    }
    if (score >= 10 && !achievements.contains('easy10')) {
      achievements.add('easy10');
    }
  } else if (difficulty == 'Medium') {
    if (score >= 1 && !achievements.contains('medium1')) {
      achievements.add('medium1');
    }
    if (score >= 10 && !achievements.contains('medium10')) {
      achievements.add('medium10');
    }
  } else if (difficulty == 'Hard') {
    if (score >= 10 && !achievements.contains('Golden')) {
      achievements.add('Golden');
    }
  }

  if (achievements.isNotEmpty) {
    await player.update({
      'achievements': achievements,
    });
  }
}
  Future<List> getAchievements(String name) async {
    final player = db.collection('players').doc(name);
    final snapshot = await player.get();

    if (snapshot.exists) {
      return snapshot.get('achievements');
    } else {
      return [];
    }
  }

  Future<int> getHighScore(String name, String difficulty) async {
  final player = db.collection('players').doc(name);
  final snapshot = await player.get();

  if (!snapshot.exists) {
    return 0;
  }

  if (difficulty == 'Easy') {
    return snapshot.get('easyHighScore');
  } else if (difficulty == 'Medium') {
    return snapshot.get('mediumHighScore');
  } else if (difficulty == 'Hard') {
    return snapshot.get('hardHighScore');
  }

  return 0;
}
}