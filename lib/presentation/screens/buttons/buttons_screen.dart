import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ButtonsScreen extends StatelessWidget {
  static const String name = 'buttons_screen';

  const ButtonsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Buttons + Material 3')),
      body: _ButtonsView(),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.arrow_back_ios_new_rounded),
        onPressed: () {
          context.pop();
        },
      ),
    );
  }
}

class _ButtonsView extends StatelessWidget {
  const _ButtonsView();

  @override
  Widget build(BuildContext context) {
    
    final colors = Theme.of(context).colorScheme;

    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 20),
        child: Wrap(
          spacing: 10,
          alignment: WrapAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {},
              child: const Text('Elevated Button'),
            ),
            const ElevatedButton(
              onPressed: null,
              child: Text('Elevated Disable'),
            ),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.access_alarm_outlined),
              label: const Text('Elevated Icon'),
            ),
            FilledButton(onPressed: () {}, child: const Text('Filled Button')),
            FilledButton.icon(onPressed: () {}, icon: const Icon(Icons.ac_unit_outlined), label: Text('Filled Icon'),),

            OutlinedButton(onPressed: () {}, child: Text('Outlined Button')),
            OutlinedButton.icon(onPressed: () {}, icon: Icon(Icons.ac_unit_sharp), label: Text('Filled Icon'),),

            TextButton(onPressed: () {}, child: Text('Text Button')),
            TextButton.icon(onPressed: () {}, icon: Icon(Icons.safety_divider_sharp), label: Text('Text Icon'),),

            IconButton(onPressed: () {}, icon: Icon(Icons.accessibility_new)),
            IconButton(onPressed: () {} ,
             icon: Icon(Icons.accessibility_new),
             style: ButtonStyle(
               backgroundColor: WidgetStateProperty.all(colors.primary),
               iconColor: WidgetStateProperty.all(Colors.white)
            ),),

            CustomButton()
          ],
        ),
      ),
    );
  }
}

class CustomButton extends StatelessWidget {
  const CustomButton({super.key});

  @override
  Widget build(BuildContext context) {
    
    final colors = Theme.of(context).colorScheme;

    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Material(
        color: colors.primary,
        child: InkWell(
          onTap: () {
            
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Text('Hello World',style: TextStyle(color: Colors.white),),
          ),
        ),
      ),
    );
  }
}
