

import 'package:flutter/material.dart';

class MoveIconExample extends StatefulWidget {
  const MoveIconExample({super.key});

  @override
  State<MoveIconExample> createState() =>
      _MoveIconExampleState();
}

class _MoveIconExampleState
    extends State<MoveIconExample> {

  bool moveRight = false;
  double top=0;

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: Center(

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 500,
              height: 700,
              child: Stack(
                children:[
                  AnimatedPositioned(
                    duration:const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                    left: 150,
                    top: top,
                    child: const Icon(
                      Icons.star,
                      size: 50,
                      color: Colors.orange,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () async{
                for(int i=0;i<5;i++){
                  await Future.delayed(
                    Duration(milliseconds: 400),
                    (){
                      setState(() {
                        top+=40;
                      });
                    }
                    );
                }
                
              },

              child: const Text("Move"),
            ),
          ],
        ),
      ),
    );
  }
}