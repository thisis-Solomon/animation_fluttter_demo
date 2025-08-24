import 'dart:math';

import 'package:flutter/material.dart';

class HomePage extends StatefulWidget{
  const HomePage({super.key});
  @override
  State<StatefulWidget> createState(){
    return _HomePageState();
  }
}

class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin{
  double _borderRadius = 100;
  final Tween<double> _backgroundScale = Tween<double>(begin: 0.0, end: 1.0);
  AnimationController? _starIconAnimation;

  @override
  void initState() {
    super.initState();
    _starIconAnimation = AnimationController(
      vsync: this,
      duration: const Duration(
        seconds: 4,
      ),
    );
    _starIconAnimation!.repeat();
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: Container(
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            _backgroundColor(),
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _sizedAnimatedButton(),
                _starIcon(),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _backgroundColor(){

    return TweenAnimationBuilder(
      tween: _backgroundScale,
      curve: Curves.easeInOutCubicEmphasized,
      duration: Duration(seconds: 1),
      builder: (_context, _scale, _child){
        return Transform.scale(
          scale: _scale,
          child: _child,
        );
      },
      child: Container(
      color: Colors.blue[900],
    ),);
  }

  Widget _sizedAnimatedButton(){
    return Center(
      child:GestureDetector(

        onTap: (){
          setState(() {
            _borderRadius += _borderRadius == 200 ? -100 : 100;
          });
        },
        child: AnimatedContainer(
          curve: Curves.bounceInOut,
          duration: const Duration(seconds: 2),
          height: _borderRadius,
          width: _borderRadius,
          decoration: BoxDecoration(color: Colors.purple[600], borderRadius: BorderRadius.circular(_borderRadius)),
          child: Text("Bounce Button", style: TextStyle(color: Colors.white, fontSize: 20),),
          alignment: Alignment.center,
        ),
      )
    );
  }

  Widget _starIcon() {
    return AnimatedBuilder(
      animation: _starIconAnimation!.view,
      builder: (_context, _child) {
        return Transform.rotate(
          angle: _starIconAnimation!.value * 2 * pi,
          child: _child,
        );
      },
      child: Icon(
        Icons.star,
        color: Colors.yellow,
        size: 100,
      ),
    );
  }
}