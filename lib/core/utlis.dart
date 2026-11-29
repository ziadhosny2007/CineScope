import 'package:flutter/material.dart';

class Utlis {
static  void showMessage(String text, BuildContext context) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }
}
