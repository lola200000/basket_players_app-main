import 'package:flutter/material.dart';
import '../model/player.dart';

class PlayerDetails extends StatelessWidget {
  final Player player;

  const PlayerDetails({super.key, required this.player});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(player.name)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              backgroundImage: NetworkImage(player.image),
              radius: 50,
            ),
            SizedBox(height: 20),
            Text('Joueur : ${player.name}', style: TextStyle(fontSize: 20)),
            Text('Âge : ${player.age} ans', style: TextStyle(fontSize: 20)),
            Text(
              'N° de maillot : ${player.id}',
              style: TextStyle(fontSize: 20),
            ),
          ],
        ),
      ),
    );
  }
}
