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
  final bool isDarkMode;

  AppTheme({
     this.isDarkMode = false,
     this.selectedColor = 0
  }):assert( selectedColor >= 0, 'Selected Color must be grather than 0'),
     assert( selectedColor < colorsList.length, 'Selected Color must be less than ${colorsList.length}');

  ThemeData getTheme() => ThemeData(
    useMaterial3: true,
    brightness: (isDarkMode)? Brightness.dark : Brightness.light,
    colorSchemeSeed: colorsList[selectedColor],
    appBarTheme: AppBarTheme(
       centerTitle: false
    )
  );
    
    AppTheme copyWith({
       int? selectedColor,
       bool? isDarkMode
    }) => AppTheme(
       selectedColor: selectedColor ?? this.selectedColor,
       isDarkMode: isDarkMode ?? this.isDarkMode
    );

}