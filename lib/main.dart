import 'package:flutter/material.dart';
import 'package:ludo_app/provider/play_key_provider.dart';
import 'package:ludo_app/view/pages/ludo_board.dart';
import 'package:provider/provider.dart';

void main() {
runApp(
  MultiProvider(providers: [
    ChangeNotifierProvider(create: (_)=>PlayKeyProvider())
  ],
  child: MyApp(),
  )
);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ludo',
      home: LudoBoardPage(),
    );
  } 
}


