import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class CustomSearchIcon extends StatelessWidget {
  final IconData icon;
  final Function()? onpressed;
  const CustomSearchIcon({required this.icon,this.onpressed});
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 45,
      width: 45,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.white.withOpacity(.05)),
      child: IconButton(onPressed: onpressed, icon: Icon(icon)),
    );
  }
}
