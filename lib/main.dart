import 'package:flutter/material.dart';
import 'package:flutter_project/view/mercato.dart';
import 'package:flutter_project/viewmodel/mercato_view_model.dart';
import 'package:provider/provider.dart';
import 'home.dart';
import 'home2.dart';
import 'view/points.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => MercatoViewModel(),
      child: MaterialApp(
        initialRoute: '/points',
        routes: {
          '/': (context) => const Home(),
          '/home2': (context) => const Home2(),
          '/points': (context) => const MyPoints(),
          '/mercato': (_) => const Mercato(),
        },
      ),
    );
  }
}
