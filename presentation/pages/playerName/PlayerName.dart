import 'package:flutter/material.dart';
import 'package:untitled1/extensial/extensial.dart';
import 'package:untitled1/presentation/pages/game/GamePage.dart';

class PlayName extends StatefulWidget {
  const PlayName({super.key});

  @override
  State<PlayName> createState() => _PlayNameState();
}

class _PlayNameState extends State<PlayName> {
  TextEditingController _playerName = TextEditingController();

  @override
  void initState() {
    super.initState();
    _playerName.addListener(() {
      setState(() {

      });
    },);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(child: Image.asset('assets/images/bg.jpg', fit: BoxFit.cover,)),
          Column(
            children: [
              Text('Player Name', style: TextStyle(color: Colors.black, fontSize: 42, fontWeight: FontWeight.w600),).pw(50),
              Spacer(),
              SizedBox(
                width: double.infinity,
                height: 70,
                child:
              TextField(
                controller: _playerName,
                style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w600),
                decoration: InputDecoration(
                   enabledBorder: OutlineInputBorder(
                     borderRadius: BorderRadius.circular(15),
                     borderSide: BorderSide(
                       color: Colors.black,
                       width: 1
                     )
                   ),
                    focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide(
                            color: Colors.black,
                            width: 1
                        )
                    ),
                  filled: true,
                  fillColor: Color.fromARGB(150,0,0,0),
                  hintText: 'Input your name',
                  hintStyle: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w400,)
                ),
              ),
              ),
              Spacer(),
              Container(
                width: 150,
                height: 55,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(15)
                ),
                child: Text('Start', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 26),).ali(Alignment.center),
              ).onTap(() {
                if(_playerName.text.isNotEmpty) {
                  Navigator.push(context, MaterialPageRoute(
                    builder: (context) =>
                        GamePage(playerName: _playerName.text),));
                }
                  },).pw(20),
              Image.asset('assets/images/bottom_bg.png'),
            ],
          ).ph(10),
        ],
      ),
    );
  }
}
