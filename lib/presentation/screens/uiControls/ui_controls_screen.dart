import 'package:flutter/material.dart';

class UiControlsScreen extends StatelessWidget {
  static const String name = 'ui_controls_screen';

  const UiControlsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("UI Controls")),
      body: _UIControlsView(),
    );
  }
}

class _UIControlsView extends StatefulWidget {
  const _UIControlsView();

  @override
  State<_UIControlsView> createState() => _UIControlsViewState();
}

enum Trasportation { car, boat, submarine, plane }

class _UIControlsViewState extends State<_UIControlsView> {
  bool isDevelopMode = true;
  bool wantsBreaFast = false;
  bool wantsBreakLunch = true;
  bool wantsBreakDinner = false;
  Trasportation selectedTranportacion = Trasportation.car;

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const ClampingScrollPhysics(),
      children: [
        SwitchListTile(
          value: isDevelopMode,
          title: Text('Dev mode'),
          subtitle: Text('Aditional Controls'),
          onChanged: (value) {
            isDevelopMode = !isDevelopMode;
            setState(() {});
          },
        ),

        ExpansionTile(
          title: Text('Transportation'),
          subtitle: Text('$selectedTranportacion'),
          children: [
            RadioListTile(
              title: Text('Car'),
              subtitle: Text('Traveling'),
              value: Trasportation.car,
              groupValue: selectedTranportacion,
              onChanged: (value) {
                selectedTranportacion = Trasportation.car;
                setState(() {});
              },
            ),
            RadioListTile(
              title: Text('Boat'),
              subtitle: Text('Traveling'),
              value: Trasportation.boat,
              groupValue: selectedTranportacion,
              onChanged: (value) {
                selectedTranportacion = Trasportation.boat;
                setState(() {});
              },
            ),
            RadioListTile(
              title: Text('Plane'),
              subtitle: Text('Traveling'),
              value: Trasportation.plane,
              groupValue: selectedTranportacion,
              onChanged: (value) {
                selectedTranportacion = Trasportation.plane;
                setState(() {});
              },
            ),
            RadioListTile(
              title: Text('Submarine'),
              subtitle: Text('Traveling'),
              value: Trasportation.submarine,
              groupValue: selectedTranportacion,
              onChanged: (value) {
                selectedTranportacion = Trasportation.submarine;
                setState(() {});
              },
            ),
          ],
        ),
      
        CheckboxListTile(
           title: Text('BreaFast'),
           subtitle: Text('What do you want ?'),
           value: wantsBreaFast,
           onChanged: (value) {
              wantsBreaFast = !wantsBreaFast;
              setState(() {
              });
           },
        ),
        CheckboxListTile(
           title: Text('Dinner'),
           subtitle: Text('What do you want ?'),
           value: wantsBreakDinner,
           onChanged: (value) {
              wantsBreakDinner = !wantsBreakDinner;
              setState(() {
              });
           },
        ),
        CheckboxListTile(
           title: Text('Lunch'), 
           subtitle: Text('What do you want ?'),
           value: wantsBreakLunch,
           onChanged: (value) {
              wantsBreakLunch = !wantsBreakLunch;
              setState(() {
              });
           },
        ),
      ],

    );
  }
}
