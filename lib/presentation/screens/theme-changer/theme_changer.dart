import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:widgets_app/presentation/providers/theme_provider.dart';

class ThemeChanger extends ConsumerWidget {
  static final String name = 'theme_changer_screen';

  const ThemeChanger({super.key});

  @override
  Widget build(BuildContext context, ref) {
    
    final isDarkMode = ref.watch(themeNotifierProvider).isDarkMode;

    return Scaffold(
      appBar: AppBar(
        title: Text('Theme Changer Screen'),
        actions: [
          IconButton(
            icon: Icon(
              (isDarkMode)
                  ? Icons.dark_mode_outlined
                  : Icons.light_mode_outlined,
            ),
            onPressed: () {
              //ref.read(isDarkModeProvider.notifier).update((state) => !state);

              ref.read(themeNotifierProvider.notifier).toggleDarkMode();
            },
          ),
        ],
      ),

      body: _ThemeChangerView(),
    );
  }
}

class _ThemeChangerView extends ConsumerWidget {
  const _ThemeChangerView();

  @override
  Widget build(BuildContext context, ref) {
    
    final List<Color> colorsList = ref.watch(colorListProvider);
    final int selectedColor = ref.watch(themeNotifierProvider).selectedColor;

    return ListView.builder(
       itemCount: colorsList.length,
       itemBuilder: (context, index) {
          final Color color = colorsList[index];

          return RadioListTile(
             title: Text('Color:', style: TextStyle(color: color),),
             subtitle: Text('${color.toARGB32()}'),
             activeColor: color,
             value: index, 
             groupValue: selectedColor, 
             onChanged: (value) {
               //ref.read(selectedColorProvider.notifier).state = index;
               ref.read(themeNotifierProvider.notifier).changeColorIndex(index);
             },
         );
       },
    );
  }
}
