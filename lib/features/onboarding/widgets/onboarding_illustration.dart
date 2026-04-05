import 'package:flutter/material.dart';

class IllustrationView extends StatelessWidget {
  final String asset;

  const IllustrationView({super.key, required this.asset});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      asset,
      height: 280,
      fit: BoxFit.contain,
    );
  }
}
