
import 'package:flutter/material.dart';

class MenuItem {
   final String title;
   final String subtitle;
   final String link;
   final IconData icon;

 const MenuItem({
     required this.title, 
     required this.subtitle, 
     required this.link, 
     required this.icon
  });
}

const appMenuItems = <MenuItem>[
   MenuItem(title: 'Buttons',subtitle: 'Severals buttons in flutter', link: '/buttons',icon: Icons.smart_button_outlined),
   MenuItem(title: 'Cards',subtitle: 'Severals cards in flutter', link: '/cards',icon: Icons.credit_card),
   MenuItem(title: 'ProgressIndicators',subtitle: 'Generals and controllers', link: '/progress',icon: Icons.refresh_rounded),
   MenuItem(title: 'SnackBars',subtitle: 'Generals and controllers', link: '/snackbars',icon: Icons.info_outline),
];

