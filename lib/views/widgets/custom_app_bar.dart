import 'package:flutter/material.dart';
import 'package:project/views/widgets/custom_search_icon.dart';

class CustomAppBar extends StatelessWidget {
  final IconData icon;
  final String title;
  final Function()? onpressed;
  const CustomAppBar({required this.icon, required this.title, this.onpressed});
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 30, color: Colors.white),
        ),
        CustomSearchIcon(onpressed: onpressed, icon: icon)
      ],
    );
  }
}
