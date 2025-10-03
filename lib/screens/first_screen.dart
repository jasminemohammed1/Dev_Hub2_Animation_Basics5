import 'package:flutter/material.dart';

class FirstScreen extends StatefulWidget {
  const FirstScreen({super.key});

  @override
  State<FirstScreen> createState() => _FirstScreenState();
}
class _FirstScreenState extends State<FirstScreen> with TickerProviderStateMixin{

  //=modifyyy
  late Animation<AlignmentGeometry>_animationgreen;
  late Animation<AlignmentGeometry>_animationyellow;
  late AnimationController _controllergreen;
  late AnimationController _controlleryellow;

  @override
  void dispose()
  {
    super.dispose();
    _controllergreen.dispose();
    _controlleryellow.dispose();

  }

  @override
  void initState() {
    _controllergreen=AnimationController(
        vsync: this,
        duration: Duration(seconds: 4),
        reverseDuration: Duration(seconds: 4)
    );
    _controlleryellow=AnimationController(
        vsync: this,
        duration: Duration(seconds: 4),
        reverseDuration: Duration(seconds: 4)
    );

    super.initState();
    _animationgreen=Tween<AlignmentGeometry>(begin: Alignment.topCenter,end: Alignment.bottomCenter).animate(_controllergreen);
    _animationyellow=Tween<AlignmentGeometry>(begin: Alignment.centerLeft,end: Alignment.centerRight).animate(_controlleryellow);
   //logic of animation value onlyyy


  }

  @override build(BuildContext context)
  {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("Transition Foo Basics"),
      ),
      body: Center(
        child: Column(
          children: [
            _getstack(),
            _getbuttons(),

          ],
        ),
      ),

    ) ;

  }


  Widget _getstack()
  {//Modifyyy
    return Expanded(
        child: Stack(
          children: [
            AlignTransition(
              alignment: _animationgreen,
              child:CircleAvatar(
                backgroundColor: Colors.green,
              ),
            ),
            AlignTransition(
              alignment: _animationyellow,
              child:  CircleAvatar(
                backgroundColor: Colors.yellow,
              ),)


          ],

        ));
  }
  Widget _getbuttons()
  {
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      children: [
        ElevatedButton(onPressed: (){
          _controllergreen.forward();

        }, child: Text("Forward")),
        ElevatedButton(onPressed: (){
          _controllergreen.reverse();

        }, child: Text("Reverse")),





      ],

    );
  }
}

