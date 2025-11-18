import 'package:flutter/cupertino.dart';
import 'package:untitled1/data/item/Item.dart';

class Failingitem extends StatefulWidget {
  final Item item;
  final Duration duration;
  final Function(Item) onEnd;
  final double posX;
  final ValueNotifier<bool> pause;
  final Function(Failingitem item, Rect itemRect) onHolizionCheck;
  const Failingitem({super.key, required this.onHolizionCheck, required this.pause, required this.posX, required this.duration, required this.onEnd, required this.item});

  @override
  State<Failingitem> createState() => _FailingitemState();
}

class _FailingitemState extends State<Failingitem> with SingleTickerProviderStateMixin {
  late Animation<double> _animation;
  late AnimationController _animationController;

  void _handlePauseChange() {
    if(mounted) {
      if(widget.pause.value) {
        _animationController.stop();
      } else {
        _animationController.forward();
      }
    }
  }
  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(vsync: this, duration: widget.duration);
    _animation = Tween<double>(begin: -30, end: 800).animate(_animationController)..addStatusListener((status) {
      if(mounted && AnimationStatus.completed == status) {
        widget.onEnd(widget.item);
      }
    },)..addListener(() {
    },);
    widget.pause.addListener(_handlePauseChange);
    _animationController.forward();
  }

  @override
  void dispose() {
     _animationController.stop();
     _animationController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(animation: _animation, builder: (context, child) {
      final _currentY = _animation.value;
      if(!widget.pause.value && mounted) {
        WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
          if(!mounted) return;
          final RenderBox? renderBox = context.findRenderObject() as RenderBox?;
          if (renderBox == null || !renderBox.hasSize) return;

          final Offset globalOffset = renderBox.localToGlobal(Offset.zero);
          final Rect itemRect = Rect.fromLTWH(
            globalOffset.dx,
            globalOffset.dy,
            renderBox.size.width,
            renderBox.size.height,
          );
          widget.onHolizionCheck(widget, itemRect);
        },);
      }
      return Positioned(left: widget.posX, top: _currentY, child: Image.asset(widget.item.assets, width: 60,),);
    },);
  }
}
