import 'package:flutter/material.dart';

class Tabbutton extends StatelessWidget {
  final String icon;
  final String selectIcon;
  final bool isActive;
  final VoidCallback onTap;

  const Tabbutton({
    super.key,
    required this.icon,
    required this.selectIcon,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: SizedBox(
        width: 30,
        height: 30,
        child: Image.asset(
          isActive ? selectIcon : icon,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
