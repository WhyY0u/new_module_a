import 'package:flutter/material.dart';
import 'package:untitled1/extensial/extensial.dart';
import 'package:untitled1/presentation/pages/playerName/PlayerName.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
           Positioned.fill(child: Image.asset('assets/images/bg.jpg', fit: BoxFit.cover,)),
          Column(
             children: [
            Text('French dessert \n collector', textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 45, fontWeight: FontWeight.w600),).ali(Alignment.topCenter).pw(30),
            Spacer(),
               Text('- GameStart -', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w600),).ali(Alignment.bottomCenter).onTap(() {
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => PlayName(),));
               },),
            SizedBox(height: 25,)
    ],
      ),
    ]
      )
    );
  }
}
