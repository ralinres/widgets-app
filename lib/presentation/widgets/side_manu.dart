import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:widgets_app/config/menu/menu_item.dart';

class SideManu extends StatefulWidget {
  
  final GlobalKey<ScaffoldState> scaffoldKey;
  
  const SideManu({super.key, required this.scaffoldKey});

  @override
  State<SideManu> createState() => _SideManuState();
}

class _SideManuState extends State<SideManu> {
  int navDrawrIndex = 1;

  @override
  Widget build(BuildContext context) {
    final bool hasNotch = MediaQuery.of(context).viewPadding.top > 35;

    return NavigationDrawer(
      selectedIndex: navDrawrIndex,
      onDestinationSelected: (value) {
        setState(() {
          navDrawrIndex = value;
        });

        final route = appMenuItems[value].link;
        context.push(route);
        widget.scaffoldKey.currentState?.closeDrawer();
      },
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(28, hasNotch ? 0 : 20, 16, 10),
          child: Text('Menu'),
        ),

        ...appMenuItems
            .sublist(0, 3)
            .map(
              (menu) => NavigationDrawerDestination(
                icon: Icon(menu.icon),
                label: Text(menu.title),
              ),
            ),

        const Padding(
          padding: EdgeInsets.fromLTRB(20, 16, 16, 10),
          child: Divider(),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(28, 10, 16, 10),
          child: Text('More Options'),
        ),
        ...appMenuItems
            .sublist(3)
            .map(
              (menu) => NavigationDrawerDestination(
                icon: Icon(menu.icon),
                label: Text(menu.title),
              ),
            ),
      ],
    );
  }
}
