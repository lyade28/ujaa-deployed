import 'package:flutter/material.dart';
import 'colors.dart';

Widget btn(String Titre, VoidCallback action) {
  return SizedBox(
    width: double.infinity,
    child: ElevatedButton(
      onPressed: action,
      style: ElevatedButton.styleFrom(
        backgroundColor: secondary,
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30.0),
        ),
        elevation: 1.0,
      ),
      child: Text(
        Titre,
        style: const TextStyle(
          color: text,
          fontSize: 18.0,
          fontWeight: FontWeight.normal,
        ),
      ),
    ),
  );
}

Widget btnWith(String Titre, VoidCallback action) {
  return SizedBox(
    width: double.infinity,
    child: InkWell(
      onTap: action,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
        child: Text(
          Titre,
          style: const TextStyle(
            color: primary,
            fontSize: 18.0,
            fontWeight: FontWeight.normal,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    ),
  );
}

Widget btnprimary(String Titre, VoidCallback action) {
  return SizedBox(
    width: double.infinity,
    child: ElevatedButton(
      onPressed: action,
      style: ElevatedButton.styleFrom(
        backgroundColor: primary,
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 15),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(50.0),
        ),
        elevation: 1.0,
      ),
      child: Text(
        Titre,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 18.0,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
  );
}
