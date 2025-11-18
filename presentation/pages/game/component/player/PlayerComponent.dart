
import 'package:flutter/material.dart';

class PlayerComponent extends StatefulWidget {
  GlobalKey playerKey;
  ValueNotifier<bool> pause;
  PlayerComponent({super.key, required this.playerKey, required this.pause});

  @override
  State<PlayerComponent> createState() => _PlayerComponentState();
}

class _PlayerComponentState extends State<PlayerComponent> {
  double posX = 0;
  @override
  Widget build(BuildContext context) {
    return  Expanded(child:
    Stack(
      children: [
        Positioned(
            left: posX,
            bottom: 0,
            child: GestureDetector(
              key: widget.playerKey,
              child: Image.asset('assets/images/player.png', width: 120, fit: BoxFit.cover,),
              onHorizontalDragUpdate: (details) {
                if(!widget.pause.value) {
                  setState(() {
                    posX += details.delta.dx;
                  });
                }
              },
            )
        ),
      ],
    ),
    );
  }
}
