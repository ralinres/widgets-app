import 'package:flutter/material.dart';

const colorsList = <Color>[
   Colors.red,
   Colors.blue,
   Colors.orange,
   Colors.yellow,
   Colors.pink,
   Colors.green,
   Colors.greenAccent,
];

class AppTheme {
  
  final int selectedColor;

  AppTheme({
     this.selectedColor = 0
  }):assert( selectedColor >= 0, 'Selected Color must be grather than 0'),
     assert( selectedColor < colorsList.length, 'Selected Color must be less than ${colorsList.length}');

  ThemeData getTheme() => ThemeData(
    useMaterial3: true,
    colorSchemeSeed: colorsList[selectedColor],
    appBarTheme: AppBarTheme(
       centerTitle: false
    )
  );

}