import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodel/points_view_model.dart';
import 'burger_menu.dart';

class MyPoints extends StatelessWidget {
  const MyPoints({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => PointsViewModel(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Chink wo Sheeeh'),
          backgroundColor: Colors.orangeAccent,
        ),
        drawer: BurgerMenu(),

        body: Consumer<PointsViewModel>(
          builder: (context, vm, child) {
            return Column(
              children: [
                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // -------- TEAM A --------
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Column(
                            children: [
                              const SizedBox(height: 20),
                              const Text(
                                'Team A',
                                style: TextStyle(
                                  fontSize: 40,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const Divider(),
                              Text(
                                '${vm.teamA}',
                                style: const TextStyle(
                                  fontSize: 60,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 20),
                              buildButton("Add 1 point", () => vm.addA(1)),
                              const SizedBox(height: 20),
                              buildButton("Add 2 points", () => vm.addA(2)),
                              const SizedBox(height: 20),
                              buildButton("Add 3 points", () => vm.addA(3)),
                            ],
                          ),
                        ),
                      ),

                      Container(width: 1, color: Colors.grey),

                      // -------- TEAM B --------
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Column(
                            children: [
                              const SizedBox(height: 20),
                              const Text(
                                'Team B',
                                style: TextStyle(
                                  fontSize: 40,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const Divider(),
                              Text(
                                '${vm.teamB}',
                                style: const TextStyle(
                                  fontSize: 60,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 20),
                              buildButton("Add 1 point", () => vm.addB(1)),
                              const SizedBox(height: 20),
                              buildButton("Add 2 points", () => vm.addB(2)),
                              const SizedBox(height: 20),
                              buildButton("Add 3 points", () => vm.addB(3)),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orangeAccent,
                      minimumSize: const Size(double.infinity, 60),
                    ),
                    onPressed: vm.reset,
                    child: const Text('Reset'),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

Widget buildButton(String label, VoidCallback onTap) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      width: double.infinity,
      height: 60,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.orangeAccent,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(label, style: const TextStyle(color: Colors.deepPurple)),
    ),
  );
}
