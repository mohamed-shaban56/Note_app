import 'package:flutter/material.dart';

class CustomButtom extends StatelessWidget {
  final VoidCallback? onTap;
  final bool isLoadding;
  const CustomButtom({this.onTap,required this.isLoadding});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: MediaQuery.of(context).size.width,
        child: Padding(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: Center(
                child: isLoadding? CircularProgressIndicator() : Text(
              'add',
              style: TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontWeight: FontWeight.bold),
            ))),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8), color: Colors.grey),
      ),
    );
  }
}
