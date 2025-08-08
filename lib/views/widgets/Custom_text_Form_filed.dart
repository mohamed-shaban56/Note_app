import 'package:flutter/material.dart';

import 'package:project/constant.dart';

class CustomTextFormfild extends StatelessWidget {
  final String hinttext;
  final void Function(String)? onChanged;
  final int maxLine;
  CustomTextFormfild({required this.hinttext, this.onChanged, this.maxLine = 1});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
          validator: (value) {
            if (value?.isEmpty ?? true)
              return 'this faild is required';
            else
              return null;
          },
          cursorColor: KPrimarycolor,
          onChanged: onChanged,
          maxLines: maxLine,
          decoration: InputDecoration(
            hintText: hinttext,
            border: OutlineBorder(),
            enabledBorder: OutlineBorder(),
            focusedBorder: OutlineBorder(KPrimarycolor),
          )),
    );
  }

  OutlineInputBorder OutlineBorder([color]) {
    return OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: color ?? Colors.white));
  }
}
