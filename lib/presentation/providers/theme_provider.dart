

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:widgets_app/config/theme/app_theme.dart';

//inmutable just to read
final colorListProvider = Provider((ref) => colorsList);

final isDarkModeProvider = StateProvider<bool>((ref) => false );

final selectedColorProvider = StateProvider<int>((ref) => 0);


// Notifier trasnform the entire class as reactive
final themeNotifierProvider = StateNotifierProvider<ThemeNotifier, AppTheme>(
   (ref) => ThemeNotifier(),
);

class ThemeNotifier extends StateNotifier<AppTheme> {
    ThemeNotifier(): super(AppTheme());

    void toggleDarkMode(){
       state = state.copyWith(isDarkMode: !state.isDarkMode);
    }

    void changeColorIndex (int colorIndex) {
        state = state.copyWith(selectedColor: colorIndex);
    }
}