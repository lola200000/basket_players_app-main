import 'package:flutter/material.dart';
import 'teams.dart';

class BurgerMenu extends StatelessWidget {
  const BurgerMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.orangeAccent),
            child: Text(
              'Menu',
              style: TextStyle(color: Colors.white, fontSize: 30),
            ),
          ),

          ListTile(
            leading: Icon(Icons.home),
            title: Text('Page d’accueil'),
            onTap: () {
              Navigator.pushNamed(context, '/');
            },
          ),

          ListTile(
            leading: Icon(Icons.score),
            title: Text('Points'),
            onTap: () {
              Navigator.pushNamed(context, '/points');
            },
          ),

          Divider(),

          ListTile(
            leading: Icon(Icons.group),
            title: Text('Team A'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => Teams(teamName: 'Team A', teamId: 1),
                ),
              );
            },
          ),

          ListTile(
            leading: Icon(Icons.group),
            title: Text('Team B'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => Teams(teamName: 'Team B', teamId: 2),
                ),
              );
            },
          ),

          ListTile(
            leading: Icon(Icons.transfer_within_a_station),
            title: Text('Mercato'),
            onTap: () {
              Navigator.pushNamed(context, '/mercato');
            },
          ),

          Divider(),

          ListTile(
            leading: Icon(Icons.close),
            title: Text('Fermer le menu'),
            onTap: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}
