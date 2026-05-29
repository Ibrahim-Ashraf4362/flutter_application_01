import 'package:flutter/material.dart';
import 'package:flutter_application_01/gradiene_conte.dart';

void main() {
  runApp(
   const  MaterialApp(
      debugShowCheckedModeBanner: false,

      home: Scaffold(
        body: GradientContainer( Color.fromARGB(255, 230, 230 , 218),
         Color.fromARGB(255, 26, 0, 142) 
        ),
      ),
    ),
  );
} 