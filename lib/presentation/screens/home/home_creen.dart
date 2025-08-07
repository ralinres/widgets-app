import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:widgets_app/config/menu/menu_item.dart';
import 'package:widgets_app/presentation/widgets/side_manu.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const String name = 'home_screen';

  @override
  Widget build(BuildContext context) {
    
    final scaffoldKey = GlobalKey<ScaffoldState>();

    return Scaffold(
      key: scaffoldKey,
       appBar: AppBar(
         title: Text('Flutter + Material 3'),
       ),
       body: _HomeView(),
       drawer: SideManu(scaffoldKey: scaffoldKey,),
    );
  }
}

class _HomeView extends StatelessWidget {
  const _HomeView();

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: appMenuItems.length,
       itemBuilder: (context, index) {
          final MenuItem item = appMenuItems[index];
          return _CustomListTile(item: item);
       },
    );
  }
}

class _CustomListTile extends StatelessWidget {
  const _CustomListTile({
    required this.item,
  });

  final MenuItem item;

  @override
  Widget build(BuildContext context) {
    
   final colors = Theme.of(context).colorScheme;

    return ListTile(
       leading: Icon(item.icon, color: colors.primary),
       trailing: Icon(Icons.arrow_forward_ios_rounded, color: colors.primary,),
       title: Text(item.title),
       subtitle: Text(item.subtitle),
       onTap: () {
         context.push(item.link);
         //context.pushNamed(CardsScreen.name);
       },
    );
  }
}


