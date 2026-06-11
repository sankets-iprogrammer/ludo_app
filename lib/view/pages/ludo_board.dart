import 'package:flutter/material.dart';
import 'package:ludo_app/provider/play_key_provider.dart';
import 'package:ludo_app/view/pages/ludo_board_components.dart';
import 'package:provider/provider.dart';

import '../../model/player_model.dart';

class LudoBoardPage extends StatefulWidget {
  const LudoBoardPage({super.key});

  @override
  State<LudoBoardPage> createState() => _LudoBoardState();
}

class _LudoBoardState extends State<LudoBoardPage> {
  List<Player> players=[];

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    PlayKeyProvider playKeyProvider =context.watch<PlayKeyProvider>();
    players = playKeyProvider.players;
    final side=MediaQuery.of(context).size.shortestSide;
    return Scaffold(
      body: Container(
        // padding: EdgeInsets.symmetric(horizontal: side*0.02),
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/background.png'),
          fit: BoxFit.cover
          )
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                BoardPlayer(player: players[0],side:side),
                BoardPlayer(player:players[1],side:side,isRight:true),
              ],
            ),
            Board(side:MediaQuery.of(context).size.shortestSide),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                BoardPlayer(player:players[3],side:side),
                BoardPlayer(player:players[2],side:side,isRight:true),
              ],
            ),
          ],
        ),
      )
      
    );
  }
}
