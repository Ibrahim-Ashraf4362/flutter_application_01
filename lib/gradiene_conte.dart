
import 'package:flutter/material.dart';
import 'package:flutter_application_01/dice_roller.dart';
var startAlignment = Alignment.topRight;
var endAlignment = Alignment.bottomLeft;

class GradientContainer extends StatelessWidget {
 const  GradientContainer(this.color1, this.color2, {super.key});
 const  GradientContainer.purp({super.key})
    : color1 = const Color.fromARGB(255, 0, 0, 0),
      color2 = Colors.indigo;
  
  final Color color2;
  final Color color1;
   
  @override
  Widget build( context) {   
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color1, color2], 
          begin: startAlignment,
          end: endAlignment,
        ),
      ),
      child: Center(
        child: DiceRoller(),
      )
    );
  }
}
/*????/class GradientContainer extends StatelessWidget {
  const GradientContainer({super.key ,  required this.colors, });
  final List<Color> colors;
  @override
  Widget build(context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: colors ,
          begin: Alignment.topRight,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Center(child: StyledText('Hello Flutter')),
    );
  }
}
*/