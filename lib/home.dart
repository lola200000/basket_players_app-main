import 'package:flutter/material.dart';
import 'view/container.dart';
import 'view/burger_menu.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Mon site'), backgroundColor: Colors.red),

      drawer: BurgerMenu(),

      // Ma grille
      body: Center(
        child: Row(
          children: [
            // barre jaune à gauche
            Container(
              width: 120,
              height: double.infinity, // prend toute la hauteur de la page
              color: Colors.yellow,
              child: Center(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/home2');
                  },
                  child: Text('Page 2'),
                ),
              ),
            ),

            const SizedBox(width: 10),

            // Expanded : la grille prend tout l'espace restant
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3, // 3 colonnes
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 0.3,
                  ),
                  itemCount: 9,
                  itemBuilder: (context, index) => const MyContainer(),
                ),
              ),
            ),

            // Petit espace à droite de la grille
            const SizedBox(width: 10),
          ],
        ),
      ),
    );
  }
}
