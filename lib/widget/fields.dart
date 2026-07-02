import 'package:flutter/material.dart';
import 'colors.dart';

Widget fieds() {
  return const TextField(
    decoration: InputDecoration(
      contentPadding: EdgeInsets.symmetric(vertical: 16, horizontal: 10),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(
            color: Color(
                0xffD0D5DD)),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(
            color: secondary),
      ),
      border: OutlineInputBorder(
        borderSide: BorderSide(color: Color(0xffD0D5DD)),
      ),
      labelStyle: TextStyle(color: Color(0xffD0D5DD)),
      fillColor: Colors.white,
      filled: true,
    ),
  );
}
