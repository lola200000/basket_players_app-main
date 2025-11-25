import 'package:flutter/material.dart';

class Home2 extends StatelessWidget {
  const Home2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Page 2'), backgroundColor: Colors.blue),

      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            Container(height: 100, width: double.infinity, color: Colors.red),

            const SizedBox(height: 10),

            Row(
              children: [
                Expanded(child: SquareBox()),
                const SizedBox(width: 10),
                Expanded(child: SquareBox()),
                const SizedBox(width: 10),
                Expanded(child: SquareBox()),
              ],
            ),

            const SizedBox(height: 10),

            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Container(height: 120, color: Colors.purple),
                ),

                const SizedBox(width: 10),
                // Carré
                Expanded(flex: 1, child: SquareBox()),

                // Rectangle
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class SquareBox extends StatelessWidget {
  const SquareBox({super.key});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1, // garantit un carré
      child: Container(color: Colors.green),
    );
  }
}
