import 'dart:developer';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:ludo_app/controller/index_controller.dart';
import 'package:ludo_app/model/board_cell.dart';
import 'package:ludo_app/model/player_model.dart';

class PlayKeyProvider extends ChangeNotifier {
  PlayKeyProvider() {
    activePlayerKeys = players[0].playkeys;
  }
  int diceSteps = 0;
  int activePlayerIndex = 0;
  Map<String, PlayKey> activePlayerKeys = {};
  Map<BoardCell,List<PlayKey>> playKeyCellLocation ={};
  List<Player> players = [
    Player(
      id: "0",
      playKeyIcon: "assets/blue_key.png",
      name: "Sanket",
      color: Colors.blue,
      isTurn: true,
      playkeys: {
        "0": PlayKey(id: "0", playerId: '0',homeLeft: 1.95,homeTop: 1.95),
        "1": PlayKey(id: "1", playerId: '0',homeLeft: 3.25,homeTop: 1.95),
        "2": PlayKey(id: "2", playerId: '0',homeLeft: 1.95,homeTop: 3.35),
        "3": PlayKey(id: "3", playerId: '0',homeLeft: 3.25,homeTop: 3.35),
      },
    ),
    Player(
      id: "1",
      playKeyIcon: "assets/green_key.png",
      name: "Arbaj",
      color: const Color.fromARGB(255, 30, 222, 78),
      isTurn: false,
      playkeys: {
        "0": PlayKey(id: "0", playerId: '1',homeLeft: 10.95,homeTop: 1.95),
        "1": PlayKey(id: "1", playerId: '1',homeLeft: 12.3,homeTop: 1.95),
        "2": PlayKey(id: "2", playerId: '1',homeLeft: 10.95,homeTop: 3.35),
        "3": PlayKey(id: "3", playerId: '1',homeLeft: 12.3,homeTop: 3.35),
      },
    ),
    Player(
      id: "2",
      playKeyIcon: "assets/red_key.png",
      name: "Lakhan",
      color: const Color.fromARGB(255, 175, 29, 59),
      isTurn: false,
      playkeys: {
        "0": PlayKey(id: "0", playerId: '2', homeLeft: 10.95,homeTop: 10.95),
        "1": PlayKey(id: "1", playerId: '2', homeLeft: 12.3,homeTop: 10.95),
        "2": PlayKey(id: "2", playerId: '2', homeLeft: 10.95,homeTop: 12.3),
        "3": PlayKey(id: "3", playerId: '2', homeLeft: 12.3,homeTop: 12.3),
      },
    ),
    Player(
      id: "3",
      playKeyIcon: "assets/yellow_key.png",
      name: "Ajinkya",
      color: const Color.fromARGB(255, 243, 200, 59),
      isTurn: false,
      playkeys: {
        "0": PlayKey(id: "0", playerId: '3', homeLeft: 1.95,homeTop: 10.95),
        "1": PlayKey(id: "1", playerId: '3', homeLeft: 3.25,homeTop: 10.95),
        "2": PlayKey(id: "2", playerId: '3', homeLeft: 1.95,homeTop: 12.3),
        "3": PlayKey(id: "3", playerId: '3', homeLeft: 3.25,homeTop: 12.3),
      },
    ),
  ];

  void setDiceSteps() {
    diceSteps = math.Random().nextInt(6) + 1;
    log("dice step modified : $diceSteps");
    notifyListeners();
  }

  void changeActivePlayKeyPosition({required String id}) async {
    PlayKey playKey =activePlayerKeys[id]!;
    log("icon clicked : steps are => $diceSteps");
    for (int i = 0; i < diceSteps; i++) {
      // log(
      //   'step: ${activePlayerKeys[id]!.step} ,right:${activePlayerKeys[id]!.top} ,left: ${activePlayerKeys[id]!.left}',
      // );
      await Future.delayed(Duration(milliseconds: 500), () {
        moveKeyPositionByStep(playKey: playKey);
        notifyListeners();
      });
      if(activePlayerKeys[id]!.step==1){break;}
    }
    if (! await checkPlayKeyOverlap(id)) {
      changeTurn();
    }
    updateCellPosition(playKey:playKey);
  }

  void changeTurn() {
    log("change turn");
    players[activePlayerIndex].isTurn = false;
    activePlayerIndex = activePlayerIndex == players.length - 1
        ? 0
        : activePlayerIndex + 1;
    players[activePlayerIndex].isTurn = true;
    activePlayerKeys = players[activePlayerIndex].playkeys;
    notifyListeners();
  }

  Future<bool> checkPlayKeyOverlap(String id) async {
    double left = activePlayerKeys[id]!.left;
    double top = activePlayerKeys[id]!.top;
    for (final player in players) {
      if (player.isTurn) continue;
      for (final playKey in player.playkeys.values) {
        if (playKey.left == left && playKey.top == top) {
          log("${playKey.id} of ${player.name} ,steps: ${playKey.step} got overlapped");
          while (playKey.step>0) {
            await Future.delayed(Duration(milliseconds: 300), () {
              moveKeyPositionByStep(playKey: playKey,desc: true);
              notifyListeners();
            });
          }
          return true;
        }
      }
    }
    return false;
  }

  void removePreviousCellPosition({required PlayKey playKey}){
    playKeyCellLocation.forEach((BoardCell cell,List<PlayKey> playKeyList){
      playKeyList.remove(playKey);
    });
  }
  
  void updateCellPosition({required PlayKey playKey}){
    removePreviousCellPosition(playKey:playKey);
    int boardPath;
    int column;
    int row;
    print(playKey.top);
    print(playKey.left);
    if(playKey.left<6){
      boardPath =0;
       column = playKey.left.toInt();
      row= (playKey.top-6).toInt();
    }else if(playKey.top<6){
      boardPath =1;
      column = (playKey.left-6).toInt();
      row= playKey.top.toInt();
    }else if(playKey.top>8){
      boardPath =2;
      column= (playKey.left-9).toInt();
      row = (playKey.top-6).toInt();
    }else{
      boardPath =3;
      column= (playKey.left-6).toInt();
      row = (playKey.top-9).toInt();
    }
        BoardCell boardCell= BoardCell(boardPath: boardPath,column: column,row: row);
    (playKeyCellLocation[boardCell] ??= []).add(playKey);
    print(playKeyCellLocation);


  }
}
