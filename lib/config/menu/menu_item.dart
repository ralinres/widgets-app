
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
   MenuItem(title: 'AnimatedContainer',subtitle: 'Generals and controllers', link: '/animated',icon: Icons.animation_outlined),
   MenuItem(title: 'UIControls',subtitle: 'Generals and controllers', link: '/ui-controls',icon: Icons.car_rental_outlined),
   MenuItem(title: 'Tutorial',subtitle: 'Generals and controllers', link: '/tutorial',icon: Icons.info_outline),
   MenuItem(title: 'Infinite Scroll',subtitle: 'Generals and controllers', link: '/infinite-scroll',icon: Icons.list_alt_outlined),
   MenuItem(title: 'Counter Screen',subtitle: 'Generals and controllers', link: '/counter',icon: Icons.plus_one_outlined),
   MenuItem(title: 'Theme Changer Screen',subtitle: 'Generals and controllers', link: '/theme-changer',icon: Icons.theater_comedy),
];

