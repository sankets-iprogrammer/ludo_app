import 'package:flutter/material.dart';

class Player{
  String playKeyIcon;
  String id;
  Color color;
  String name;
  bool isTurn;
  Map<String,PlayKey> playkeys;
  Player({required this.id, required this.color,required this.name,this.isTurn=false,required this.playkeys ,required this.playKeyIcon});
}


class PlayKey{
  String id;
  double homeTop;
  double homeLeft;
  double top;
  double left;
  int step;
  String playerId;
  PlayKey({this.step=0,required this.playerId,this.left=0,this.top=0,required this.id,required this.homeLeft,required this.homeTop}){
    top=homeTop;
    left=homeLeft;
  }
}
