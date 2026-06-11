import 'dart:math';
import 'package:flutter/material.dart';
import 'package:ludo_app/provider/play_key_provider.dart';
import 'package:provider/provider.dart';

import '../../model/player_model.dart';

class Board extends StatefulWidget {
 final double side;
  const Board({super.key,required this.side});

  @override
  State<Board> createState() => _BoardState();
}

class _BoardState extends State<Board> {
  List<Player> players = [];
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    PlayKeyProvider playKeyProvider = context.read<PlayKeyProvider>();
    final List<Player> players = playKeyProvider.players;
    return LayoutBuilder(
      builder: (_, constraints) {
        double cellWidth = widget.side / 15;
        return Stack(
          children: [
            Container(
              height:  widget.side ,
              width:  widget.side ,
              clipBehavior: Clip.hardEdge,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Expanded(
                    flex: 2,
                    child: Row(
                      children: [
                        BoardHome(player: players[0]),
                        boardPath(players[1]),
                        BoardHome(player: players[1]),
                      ],
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Row(
                      children: [
                        boardPath(players[0], horizontal: true),
                        centralHome(
                          players.map((player) => player.color).toList(),
                        ),
                        boardPath(players[2], horizontal: true, reverse: true),
                      ],
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Row(
                      children: [
                        BoardHome(player: players[3]),
                        boardPath(players[3], reverse: true),
                        BoardHome(player: players[2]),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          for(final player in players)
            for (final playKey in player.playkeys.values)
              AnimatedPositioned(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                // top: cellWidth * playKey.top,
                // left: cellWidth * playKey.left,
                top: cellWidth * playKey.top-(player.isTurn?cellWidth*0.4:cellWidth*0.2),
                left: cellWidth * playKey.left-(player.isTurn?cellWidth*0.1:cellWidth*0),
                width:player.isTurn? cellWidth*1.0 :cellWidth *0.9,
                height: player.isTurn? cellWidth*1.0 :cellWidth *0.9,
                child: GestureDetector(
                  onTap: () {
                    if(!player.isTurn)return;
                    playKeyProvider.changeActivePlayKeyPosition(id: playKey.id);
                  },
                  child:Image.asset(player.playKeyIcon) 
                ),
              ),
          ],
        );
      },
    );
  }
}

class BoardHome extends StatefulWidget {
  final Player player;
  const BoardHome({super.key, required this.player});

  @override
  State<BoardHome> createState() => _BoardHomeState();
}

class _BoardHomeState extends State<BoardHome> {
  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 2,
      child: Container(
        height: double.infinity,
        decoration: BoxDecoration(color: widget.player.color),
        child: LayoutBuilder(
          builder: (_, constraints) {
            final margin = (constraints.maxWidth) * 1 / 6;
            return Container(
              height: double.infinity,
              width: double.infinity,
              margin: EdgeInsets.all(margin),
              decoration: BoxDecoration(color: Colors.white),
              child: Container(
                height: double.infinity,
                width: double.infinity,
                margin: EdgeInsets.all(margin / 1.5),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    for (int i = 0; i < 2; i++)
                      Column(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          for (int i = 0; i < 2; i++)
                            Container(
                              width: margin,
                              height: margin,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: widget.player.color,
                                border: Border(),
                              ),
                            ),
                        ],
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

Widget boardPath(
  Player player, {
  bool horizontal = false,
  bool reverse = false,
}) {
  return Expanded(
    flex: (horizontal ? 2 : 1),
    child: Column(
      children: [
        for (int i = 0; i < (horizontal ? 3 : 6); i++)
          Expanded(
            child: Row(
              children: [
                for (int j = 0; j < (horizontal ? 6 : 3); j++)
                  Expanded(
                    child: Container(
                      height: double.infinity,
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(),
                          right: BorderSide(),
                        ),
                        color: isColored(horizontal, reverse, i, j)
                            ? player.color
                            : Colors.white,
                      ),
                      // child: Text(
                      //   horizontal?reverse?((2-i)*6+(5-j)).toString():(i*6+j).toString():reverse?(j*6+5-i).toString():(((2-j)*6)+i).toString()
                      // ),
                    ),
                  ),
              ],
            ),
          ),
      ],
    ),
  );
}

Widget centralHome(List<Color> colors) {
  return Expanded(
    flex: 1,
    child: Container(
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 228, 228, 228),
      ),
      child: Stack(
        children: [
          LayoutBuilder(
            builder: (_, constraints) {
              final side = constraints.maxWidth;
              return CustomPaint(
                size: Size(side, side),
                painter: TriangleBoxPainter(
                  top: colors[1],
                  bottom: colors[3],
                  right: colors[2],
                  left: colors[0],
                ),
              );
            },
          ),
        ],
      ),
    ),
  );
}

class BoardPlayer extends StatefulWidget {
  final Player player;
  final double side;
  final bool isRight;
  const BoardPlayer({
    super.key,
    required this.player,
    required this.side,
    this.isRight = false,
  });

  @override
  State<BoardPlayer> createState() => _BoardPlayerState();
}

class _BoardPlayerState extends State<BoardPlayer> {
  @override
  Widget build(BuildContext context) {
    // PlayKeyProvider playKeyProvider = context.read<PlayKeyProvider>();
    return Padding(
      padding: EdgeInsets.symmetric(vertical: widget.side * 0.02),
      child: Row(
        children: [
          !widget.isRight
              ? Text("")
              : widget.player.isTurn
              ? Row(
                  children: [
                    SizedBox(
                      width: widget.side * 0.13,
                      height: widget.side * 0.13,
                      child: BoardDice(side:widget.side),
                    ),
                    SizedBox(width: widget.side * 0.02),
                  ],
                )
              : Text(""),
          Container(
            padding: EdgeInsets.symmetric(vertical: widget.side * 0.02),
            width: widget.side * 0.15,
            decoration: BoxDecoration(
              border: Border.all(color: Color.fromARGB(255, 95, 143, 242)),
              color: const Color.fromARGB(255, 31, 56, 117),
              borderRadius: BorderRadius.circular(5),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: widget.side * 0.05,
                  width: widget.side * 0.05,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Image.asset('assets/player_avtar.png'),
                ),
                SizedBox(height: widget.side * 0.01),
                Text(
                  widget.player.name,
                  style: TextStyle(
                    fontSize: widget.side * 0.025,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          widget.isRight
              ? Text("")
              : widget.player.isTurn
              ? Row(
                  children: [
                    SizedBox(width: widget.side * 0.02),
                    SizedBox(
                      width: widget.side * 0.13,
                      height: widget.side * 0.13,
                      child: BoardDice(side:widget.side),
                    ),
                  ],
                )
              : Text(""),
        ],
      ),
    );
  }
}

class BoardDice extends StatefulWidget {
  final double side;
  const BoardDice({super.key,required this.side});

  @override
  State<BoardDice> createState() => _BoardDiceState();
}

class _BoardDiceState extends State<BoardDice> {

  Image getDiceImage(int number) {
      switch (number) {
        case 1:
          return Image.asset('assets/dice/dice_1.png',fit: BoxFit.cover);
        case 2:
          return Image.asset('assets/dice/dice_2.png',fit: BoxFit.cover);
        case 3:
          return Image.asset('assets/dice/dice_3.png',fit: BoxFit.cover);
        case 4:
          return Image.asset('assets/dice/dice_4.png',fit: BoxFit.cover);
        case 5:
          return Image.asset('assets/dice/dice_5.png',fit: BoxFit.cover);
        case _:
          return Image.asset('assets/dice/dice_6.png',fit: BoxFit.cover);
      }
    }

  @override
  Widget build(BuildContext context) {
    PlayKeyProvider playKeyProvider = context.read<PlayKeyProvider>();
    return Container(
      padding: EdgeInsets.all(2),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: const Color.fromARGB(255, 191, 210, 249),
      ),
      child: GestureDetector(
        onTap: () {
          playKeyProvider.setDiceSteps();
        },
        child:AnimatedSwitcher(
          duration: Duration(milliseconds: 400),
          switchInCurve: Curves.easeInOut,
          switchOutCurve: Curves.easeInOut,
          transitionBuilder: (child, animation) {
            return RotationTransition(turns: animation,child: child,);
          },
          child:SizedBox(
            key: ValueKey(playKeyProvider.diceSteps),
            height: widget.side,width: widget.side,
            child: getDiceImage(playKeyProvider.diceSteps),)
          ,) 
      ),
    );
  }
}

bool isColored(bool horizontal, bool reverse, int row, int column) {
  if (horizontal) {
    if ((row == 1 && (reverse ? column < 5 : column > 0)) ||
        (row == (reverse ? 2 : 0) && column == (reverse ? 4 : 1))) {
      return true;
    } else {
      return false;
    }
  } else {
    if ((column == 1 && (reverse ? row < 5 : row > 0)) ||
        (column == (reverse ? 0 : 2) && row == (reverse ? 4 : 1))) {
      return true;
    } else {
      return false;
    }
  }
}

class TriangleBoxPainter extends CustomPainter {
  final Color top;
  final Color right;
  final Color bottom;
  final Color left;

  TriangleBoxPainter({
    this.top = Colors.white,
    this.right = Colors.white,
    this.bottom = Colors.white,
    this.left = Colors.white,
  });
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    // TOP
    final topPaint = Paint()..color = top;

    final topPath = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, 0)
      ..lineTo(center.dx, center.dy)
      ..close();

    // RIGHT
    final rightPaint = Paint()..color = right;

    final rightPath = Path()
      ..moveTo(size.width, 0)
      ..lineTo(size.width, size.height)
      ..lineTo(center.dx, center.dy)
      ..close();

    // BOTTOM
    final bottomPaint = Paint()..color = bottom;

    final bottomPath = Path()
      ..moveTo(0, size.height)
      ..lineTo(size.width, size.height)
      ..lineTo(center.dx, center.dy)
      ..close();

    // LEFT
    final leftPaint = Paint()..color = left;

    final leftPath = Path()
      ..moveTo(0, 0)
      ..lineTo(0, size.height)
      ..lineTo(center.dx, center.dy)
      ..close();

    // Draw triangles
    canvas.drawPath(topPath, topPaint);
    canvas.drawPath(rightPath, rightPaint);
    canvas.drawPath(bottomPath, bottomPaint);
    canvas.drawPath(leftPath, leftPaint);

    // Border
    final borderPaint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), borderPaint);

    // Diagonal lines
    canvas.drawLine(Offset(0, 0), Offset(size.width, size.height), borderPaint);

    canvas.drawLine(Offset(size.width, 0), Offset(0, size.height), borderPaint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
