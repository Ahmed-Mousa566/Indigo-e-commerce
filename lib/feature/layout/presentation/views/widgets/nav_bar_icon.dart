import 'package:flutter/material.dart';

class NavBadgeIcon extends StatelessWidget {
  const NavBadgeIcon({super.key, required this.icon, this.count = 0});
  final IconData icon;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Badge(
      isLabelVisible: count > 0,
      label: Text('$count'),
      backgroundColor: const Color(0xFF97E9FE),
      textColor: const Color(0xFF004F5A),
      child: Icon(icon),
    );
  }
}