import 'package:cloud_firestore/cloud_firestore.dart';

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

  String formatDiff(String difficulty){
    if (difficulty == 'Easy') {
      return 'easyHighScore';
    } else if (difficulty == 'Medium') {
      return 'mediumHighScore';
    } else if (difficulty == 'Hard') {
      return 'hardHighScore';
    }
    return "";
  }

  Future<void> getLeaderboard(String difficulity) async {
    
  }
}