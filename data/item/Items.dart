import 'package:untitled1/data/item/Item.dart';

class Items {
  static List<Item> item = [
    Item(name: 'Baguette', assets: 'assets/images/Baguette.png', score: 10),
    Item(name: 'Macaron', assets: 'assets/images/macaron.png', score: 20),
    Item(name: 'Puff', assets: 'assets/images/puff.png', score: 30, time: 30),
    Item(name: 'FishBone', assets: 'assets/images/fishbone.png', score: -20, health: -1),
    Item(name: 'Bone', assets: 'assets/images/bone.png', score: -10),
  ];
}