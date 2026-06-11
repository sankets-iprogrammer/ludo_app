import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:ludo_app/model/player_model.dart';

List<int> getIndex(int count) {
  int rem = (count - 5) % 13;
  if (count < 6) {
    return [0, count];
  } else if (((count - 5) ~/ 13) < 3) {
    if (rem == 0) {
      return [(count - 5) ~/ 13, 5];
    } else {
      return [
        1 + (count - 5) ~/ 13,
        rem < 6
            ? 18 - rem
            : rem == 7
            ? 6
            : -8 + rem,
      ];
    }
  } else {
    print("third");
    print(rem);
    return [0, rem < 7 ? 18 - rem : rem - 1];
  }
}




void moveKeyPositionByStep({required PlayKey playKey, bool desc = false}) {
  if (desc) {
    switch (playKey.step) {
      case 0:
        log("in case 0");
        playKey.top=playKey.homeTop;
        playKey.left=playKey.homeLeft;

      case 6 || 19 || 32 || 45:
      log("in case 6 || 19 || 32 || 45");
        if (playKey.left == 6) {
          playKey.top++;
          playKey.left--;
        } else if (playKey.top == 6) {
          playKey.top--;
          playKey.left--;
        } else if (playKey.left == 5) {
          playKey.top++;
          playKey.left++;
        } else {
          playKey.top--;
          playKey.left++;
        }
      case 12 || 13 || 25 || 26 || 38 || 39 || 51:
      log("in case 12 || 13 || 25 || 26 || 38 || 39 || 51");
        playKey.top == 0
            ? playKey.left--
            : playKey.top == 14
            ? playKey.left++
            : playKey.left == 0
            ? playKey.top++
            : playKey.top--;
      case > 50:
      log("in case 50");
        playKey.left < 6
            ? playKey.left--
            : playKey.top < 6
            ? playKey.top--
            : playKey.left > 68
            ? playKey.left++
            : playKey.top++;
      case _:
      log("in case _");
        playKey.left == 6
            ? playKey.top++
            : playKey.top == 6
            ? playKey.left--
            : playKey.left == 8
            ? playKey.top--
            : playKey.left++;
    }
    playKey.step--;
  } else {
    switch (playKey.step) {
      case 0:
        log("in case 0");
        if (playKey.left<4 && playKey.top<4){
          playKey.top=6;
          playKey.left=1;
        }else if(playKey.left>9 && playKey.top<4){
          playKey.top=1;
          playKey.left=8;
        }else if(playKey.left>9 && playKey.top>9){
          playKey.top=8;
          playKey.left=13;
        }else{
          playKey.top=13;
          playKey.left=6;
        }

      case 5 || 18 || 31 || 44:
        if (playKey.left == 5) {
          playKey.top--;
          playKey.left++;
        } else if (playKey.top == 5) {
          playKey.top++;
          playKey.left++;
        } else if (playKey.left == 6) {
          playKey.top--;
          playKey.left--;
        } else {
          playKey.top++;
          playKey.left--;
        }
      case 11 || 12 || 24 || 25 || 37 || 38 || 50:
        playKey.top == 0
            ? playKey.left++
            : playKey.top == 14
            ? playKey.left--
            : playKey.left == 0
            ? playKey.top--
            : playKey.top++;
      case > 50:
        playKey.left < 6
            ? playKey.left++
            : playKey.top < 6
            ? playKey.top++
            : playKey.left > 8
            ? playKey.left--
            : playKey.top--;
      case _:
        playKey.left == 6
            ? playKey.top--
            : playKey.top == 6
            ? playKey.left++
            : playKey.left == 8
            ? playKey.top++
            : playKey.left--;
    }
    playKey.step++;
  }
}
