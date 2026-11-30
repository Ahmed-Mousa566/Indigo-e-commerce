import 'package:flutter/material.dart';

class NavBarIcon extends StatelessWidget {
  const NavBarIcon({super.key, required this.icon, this.count = 0});
  final IconData icon;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Icon(icon);
  }
}
