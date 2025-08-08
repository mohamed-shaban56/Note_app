import 'package:flutter/material.dart';

class ColorItem extends StatelessWidget {
  const ColorItem({required this.isClicked, required this.color});
  final bool isClicked;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6),
        child: isClicked
            ? CircleAvatar(
                radius: 32,
                backgroundColor: Colors.white,
                child: CircleAvatar(
                  radius: 29,
                  backgroundColor: color,
                ),
              )
            : CircleAvatar(
                radius: 32,
                backgroundColor: color,
              ));
  }
}
