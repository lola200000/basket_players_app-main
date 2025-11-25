import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_project/viewmodel/mercato_view_model.dart';
import '../view/player_details.dart';

class Mercato extends StatelessWidget {
  const Mercato({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mercato')),

      body: Consumer<MercatoViewModel>(
        builder: (context, vm, child) {
          if (vm.mercato.isEmpty) {
            return const Center(child: Text('Pas de joueur'));
          }

          return ListView.builder(
            itemCount: vm.mercato.length,
            itemBuilder: (context, i) {
              final p = vm.mercato[i];

              return ListTile(
                title: Text(p.name),
                subtitle: Text('Age : ${p.age}'),
                leading: CircleAvatar(backgroundImage: NetworkImage(p.image)),

                trailing: IconButton(
                  icon: const Icon(Icons.remove_circle_outline),
                  onPressed: () {
                    vm.removeFromMercatoById(p.id);
                  },
                ),

                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => PlayerDetails(player: p)),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
