import 'package:flutter/material.dart';
import 'package:flutter_project/viewmodel/mercato_view_model.dart';
import 'package:provider/provider.dart';
import '../view/player_details.dart';
import '../viewmodel/teams_view_model.dart';

class Teams extends StatelessWidget {
  final String teamName;
  final int teamId;

  const Teams({super.key, required this.teamName, required this.teamId});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) {
        final vm = TeamViewModel();
        vm.fetchPlayers(teamId);
        return vm;
      },

      child: Scaffold(
        appBar: AppBar(title: Text(teamName)),

        body: Consumer<TeamViewModel>(
          builder: (context, vm, child) {
            return ListView.builder(
              itemCount: vm.players.length,
              itemBuilder: (context, index) {
                final p = vm.players[index];

                return ListTile(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => PlayerDetails(player: p),
                      ),
                    );
                    print("Joueur ${p.id} sélectionné");
                  },
                  title: Text(p.name),
                  subtitle: Text("Âge : ${p.age}"),
                  leading: CircleAvatar(backgroundImage: NetworkImage(p.image)),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        p.id.toString(),
                        style: const TextStyle(fontSize: 26),
                      ),
                      IconButton(
                        icon: Icon(Icons.delete, color: Colors.red),
                        onPressed: () {
                          final mercatoVm = context.read<MercatoViewModel>();
                          mercatoVm.addToMercato(p);

                          vm.removePlayerById(p.id);
                        },
                      ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
