
import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:untitled1/data/item/Item.dart';
import 'package:untitled1/data/item/Items.dart';
import 'package:untitled1/extensial/extensial.dart';
import 'package:untitled1/presentation/pages/game/component/animation/FailingItem.dart';
import 'package:untitled1/presentation/pages/game/component/player/Player.dart';
import 'package:untitled1/presentation/pages/game/component/player/PlayerComponent.dart';

class GamePage extends StatefulWidget {
  final String playerName;
  const GamePage({super.key, required this.playerName});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  int points = 0;
  int health = 3;
  int time = 30;
  int pointsToSpeed = 0;
  int durationSpawn = 3000;
  double posX = 0;
  ValueNotifier<bool> pause = ValueNotifier(false);
  List<Failingitem> failingItems = [];
  List<Item> completeItem = [];
  Timer? spawnItemTimer;
  Timer? gamerTimer;
  Random random = Random();
  Player player = Player(player_key: GlobalKey());
  int minute = 0;
  int secods = 30;

  Future<void> _gamerTimer() async {
    gamerTimer = Timer.periodic(Duration(seconds: 1), (timer) {
      if(!pause.value) {
        setState(() {
          time--;
          secods--;
          if(secods == 0) {
            if(minute != 0) {
              minute--;
            } else {
              //gameOver
            }
          }
        });
      }
    },);
  }

  Rect getPositionPlayer() {
    final RenderBox? playerBox = player.player_key.currentContext?.findRenderObject() as RenderBox?;
    if (playerBox == null || !playerBox.hasSize) {
      return Rect.zero;
    }
    final Offset playerOffset = playerBox.localToGlobal(Offset.zero);
    final Size playerSize = playerBox.size;
    return Rect.fromLTWH(playerOffset.dx, playerOffset.dy, playerSize.width, playerSize.height);
  }
  void onHolizionCheck(Failingitem item, Rect itemRect) {
    final playerRect = getPositionPlayer();
    if (playerRect == Rect.zero) return;

    if (itemRect.overlaps(playerRect)) {
      if (failingItems.contains(item)) {
        setState(() {
          failingItems.remove(item);
          if (item.item.time != null) time += item.item.time!;
          if (item.item.health != null) health += item.item.health!;
          if (item.item.score != null) points += item.item.score!;
          completeItem.add(item.item);
        });
      }
    }
  }

  Future<void> _spawnItemInit() async {
    spawnItemTimer = Timer.periodic(Duration(milliseconds: durationSpawn), (timer) {
      final screenWidth = MediaQuery.of(context).size.width;
      final itemWidth = 60;
      final padding = itemWidth / 2;
      final randomX = padding + random.nextDouble() * (screenWidth - 2 * padding);
      late final Failingitem failingItem;
      failingItem = Failingitem(
         onHolizionCheck: onHolizionCheck,
          pause: pause,
          key: UniqueKey(),
          posX: randomX, duration: Duration(milliseconds: durationSpawn),
          onEnd: (item) {
        setState(() {
          failingItems.remove(failingItem);
          if(item.name != 'FishBone' && item.name != 'Bone') {
            health--;
          }
        });
      }, item: Items.item[random.nextInt(Items.item.length)]);
      setState(() {
        failingItems.add(failingItem);
      });
    });
  }

  @override
  void initState() {
    super.initState();
    _gamerTimer();
    _spawnItemInit();
  }
  @override
  void dispose() {
    super.dispose();
  }

  String formatTime(int seconds) {
    final int min = seconds ~/ 60;
    final int sec = seconds % 60;

    final String minutes = min.toString().padLeft(2, '0');  // 5 → "05"
    final String secs = sec.toString().padLeft(2, '0');     // 3 → "03"

    return '$minutes:$secs';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(child: Image.asset('assets/images/bg.jpg', fit: BoxFit.cover,)),
          ...failingItems,
          Column(
            children: [
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Stack(
                    children: [
                      Image.asset('assets/images/title_bg.png', width: 155, height: 55, fit: BoxFit.fill,),
                      Image.asset('assets/images/board.png', width: 38, fit: BoxFit.cover,).ph(15).pw(3),
                      Text('${points}', style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w600),).ph(70).pw(8),
                    ],
                  ),
                  Image.asset('assets/images/stop.png', width: 50, fit: BoxFit.cover,)

                ],
              ),
              SizedBox(height: 5,),
              Stack(
                children: [
                  Image.asset('assets/images/title_bg.png', width: 125, height: 52, fit: BoxFit.fill,),
                  Image.asset('assets/images/life.png', width: 38, fit: BoxFit.cover,).ph(15).pw(7),
                  Text('${health}', style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w600),).ph(60).pw(8),
                ],
              ).ali(Alignment.topLeft),
              SizedBox(height: 5,),
              Text('Time: ${formatTime(time)}', style: TextStyle(color: Colors.black, fontSize: 28, fontWeight: FontWeight.w600),).ali(Alignment.topLeft),
            ],
          ).pw(30).ph(15),
          Spacer(),
        Expanded(child:
        Column(
          mainAxisSize: MainAxisSize.min,
              children: [
                PlayerComponent(playerKey: player.player_key, pause: pause),

              Image.asset('assets/images/bottom_bg.png',),
              Image.asset('assets/images/bottom_bg.png',),
    ],
    ),
        )
    ],
          )
        ],
      ),
    );
  }
}
